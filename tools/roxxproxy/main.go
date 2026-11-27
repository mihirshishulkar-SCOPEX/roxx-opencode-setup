package main

import (
	"bufio"
	"bytes"
	"crypto/tls"
	"encoding/json"
	"fmt"
	"io"
	"log"
	"net"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"time"
)

// ─── Config ──────────────────────────────────────────────────────────────────

const (
	listenAddr       = "127.0.0.1:20130"
	vaultFile        = "/root/.roxxpool/vault.json"
	googleTokenURL   = "https://oauth2.googleapis.com/token"
	antigravityOAuth = "/root/.gemini/antigravity-cli/antigravity-oauth-token"
	clientID         = "1071006060591-tmhssin2h21lcre235vtolojh4g403ep.apps.googleusercontent.com"
	cooldownSec      = 1800
)

// ─── Vault structs ────────────────────────────────────────────────────────────

type Account struct {
	Name         string  `json:"name"`
	AccessToken  string  `json:"access_token"`
	RefreshToken string  `json:"refresh_token"`
	Expiry       string  `json:"expiry"`
	Status       string  `json:"status"`
	CooldownUtil float64 `json:"cooldown_until"`
	ReqCount     int     `json:"request_count"`
	AddedAt      string  `json:"added_at"`
}

type Vault struct {
	ActiveAccount string             `json:"active_account"`
	Accounts      map[string]Account `json:"accounts"`
}

// ─── Pool ────────────────────────────────────────────────────────────────────

type Pool struct {
	mu         sync.Mutex
	vault      Vault
	rotateCount int
}

func (p *Pool) load() {
	data, err := os.ReadFile(vaultFile)
	if err != nil {
		log.Printf("[!] Vault load error: %v", err)
		return
	}
	if err := json.Unmarshal(data, &p.vault); err != nil {
		log.Printf("[!] Vault parse error: %v", err)
	}
}

func (p *Pool) save() {
	data, _ := json.MarshalIndent(p.vault, "", "  ")
	_ = os.WriteFile(vaultFile, data, 0600)
}

func (p *Pool) activeToken() string {
	p.mu.Lock()
	defer p.mu.Unlock()
	if acc, ok := p.vault.Accounts[p.vault.ActiveAccount]; ok {
		return acc.AccessToken
	}
	return ""
}

func (p *Pool) refreshToken(acc *Account) (string, error) {
	vals := url.Values{}
	vals.Set("client_id", clientID)
	vals.Set("grant_type", "refresh_token")
	vals.Set("refresh_token", acc.RefreshToken)

	resp, err := http.PostForm(googleTokenURL, vals)
	if err != nil {
		return "", err
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)

	var result map[string]interface{}
	if err := json.Unmarshal(body, &result); err != nil {
		return "", err
	}
	tok, ok := result["access_token"].(string)
	if !ok || tok == "" {
		return "", fmt.Errorf("no access_token in response: %s", string(body))
	}
	return tok, nil
}

func (p *Pool) rotate(exhaustedName string) string {
	p.mu.Lock()
	defer p.mu.Unlock()
	p.load()

	now := float64(time.Now().Unix())
	accounts := p.vault.Accounts

	// Mark exhausted
	if exhaustedName != "" {
		if acc, ok := accounts[exhaustedName]; ok {
			acc.Status = "exhausted"
			acc.CooldownUtil = now + cooldownSec
			accounts[exhaustedName] = acc
			log.Printf("[⚡] Marked '%s' as EXHAUSTED (cooldown %ds)", exhaustedName, cooldownSec)
		}
	}

	// Find candidates
	type candidate struct {
		count int
		name  string
	}
	var candidates []candidate
	for name, acc := range accounts {
		if name == exhaustedName && len(accounts) > 1 {
			continue
		}
		if now >= acc.CooldownUtil {
			candidates = append(candidates, candidate{acc.ReqCount, name})
		}
	}

	// Reset cooldowns if all exhausted
	if len(candidates) == 0 {
		log.Printf("[!] All accounts exhausted — resetting cooldowns and cycling anyway")
		for name, acc := range accounts {
			if name == exhaustedName {
				continue
			}
			acc.Status = "healthy"
			acc.CooldownUtil = 0
			accounts[name] = acc
			candidates = append(candidates, candidate{acc.ReqCount, name})
		}
	}

	if len(candidates) == 0 {
		log.Printf("[!] Only one account in pool — retrying same account")
		if acc, ok := accounts[exhaustedName]; ok {
			acc.Status = "healthy"
			acc.CooldownUtil = 0
			accounts[exhaustedName] = acc
		}
		p.vault.Accounts = accounts
		p.save()
		return exhaustedName
	}

	sort.Slice(candidates, func(i, j int) bool {
		return candidates[i].count < candidates[j].count
	})
	bestName := candidates[0].name

	// Refresh access token
	acc := accounts[bestName]
	newTok, err := p.refreshToken(&acc)
	if err != nil {
		log.Printf("[!] Failed to refresh token for '%s': %v", bestName, err)
	} else {
		acc.AccessToken = newTok
	}
	acc.Status = "healthy"
	acc.ReqCount++
	accounts[bestName] = acc
	p.vault.ActiveAccount = bestName
	p.vault.Accounts = accounts
	p.save()

	// Sync to disk for CLI
	syncTokenToDisk(acc)

	p.rotateCount++
	log.Printf("[⚡ ROTATE #%d] Active account → '%s' | Token refreshed: %v", p.rotateCount, bestName, err == nil)
	return bestName
}

func syncTokenToDisk(acc Account) {
	tokenObj := map[string]interface{}{
		"token": map[string]interface{}{
			"access_token":  acc.AccessToken,
			"token_type":    "Bearer",
			"refresh_token": acc.RefreshToken,
			"expiry":        acc.Expiry,
		},
		"auth_method": "consumer",
	}
	data, _ := json.Marshal(tokenObj)
	paths := []string{
		antigravityOAuth,
		filepath.Join(os.Getenv("HOME"), ".gemini/antigravity-cli/antigravity-oauth-token"),
		"/home/roxx/.gemini/antigravity-cli/antigravity-oauth-token",
	}
	for _, p := range paths {
		_ = os.MkdirAll(filepath.Dir(p), 0755)
		_ = os.WriteFile(p, data, 0600)
	}
}

// ─── Proxy ───────────────────────────────────────────────────────────────────

var pool = &Pool{}

func isExhausted(statusCode int, body []byte) bool {
	if statusCode == 429 {
		return true
	}
	if statusCode == 429 || statusCode == 503 {
		return true
	}
	exhaustedKeywords := []string{
		"RESOURCE_EXHAUSTED",
		"QuotaFailure",
		"quota exceeded",
		"rate limit",
		"RemainingFcaQuota\":0",
	}
	lbody := strings.ToLower(string(body))
	for _, kw := range exhaustedKeywords {
		if strings.Contains(lbody, strings.ToLower(kw)) {
			return true
		}
	}
	return false
}

func injectToken(req *http.Request, token string) {
	if token != "" {
		req.Header.Set("Authorization", "Bearer "+token)
	}
}

func doRequest(req *http.Request) (*http.Response, []byte, error) {
	client := &http.Client{
		Timeout: 120 * time.Second,
		Transport: &http.Transport{
			TLSClientConfig: &tls.Config{InsecureSkipVerify: false},
			DialContext: (&net.Dialer{
				Timeout:   10 * time.Second,
				KeepAlive: 30 * time.Second,
			}).DialContext,
		},
	}
	resp, err := client.Do(req)
	if err != nil {
		return nil, nil, err
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)
	return resp, body, nil
}

func cloneRequest(original *http.Request, body []byte) *http.Request {
	cloned := original.Clone(original.Context())
	cloned.Body = io.NopCloser(bytes.NewReader(body))
	cloned.ContentLength = int64(len(body))
	return cloned
}

func handler(w http.ResponseWriter, r *http.Request) {
	// Read body once
	bodyBytes, _ := io.ReadAll(r.Body)
	r.Body.Close()

	const maxRetries = 6

	var (
		resp     *http.Response
		respBody []byte
		lastErr  error
	)

	for attempt := 0; attempt < 6; attempt++ {
		outReq := cloneRequest(r, bodyBytes)
		outReq.RequestURI = ""

		// Inject current active token
		tok := pool.activeToken()
		injectToken(outReq, tok)

		resp, respBody, lastErr = doRequest(outReq)
		if lastErr != nil {
			log.Printf("[!] Request error (attempt %d): %v", attempt+1, lastErr)
			if attempt < 5 {
				time.Sleep(500 * time.Millisecond)
				continue
			}
			http.Error(w, "upstream request failed: "+lastErr.Error(), 502)
			return
		}

		if isExhausted(resp.StatusCode, respBody) {
			active := pool.vault.ActiveAccount
			log.Printf("[!] QUOTA/429 DETECTED on account '%s' (attempt %d) — rotating...", active, attempt+1)
			pool.rotate(active)
			continue
		}

		// Success
		break
	}

	// Write response back to client
	for k, vs := range resp.Header {
		for _, v := range vs {
			w.Header().Add(k, v)
		}
	}
	w.WriteHeader(resp.StatusCode)
	_, _ = w.Write(respBody)
}

// Workaround for compile-time constant (avoids pool not-yet-initialized issue)
func len_accounts_or(def int) int { return def }

func statusHandler(w http.ResponseWriter, r *http.Request) {
	pool.mu.Lock()
	defer pool.mu.Unlock()

	w.Header().Set("Content-Type", "application/json")
	out := map[string]interface{}{
		"active_account": pool.vault.ActiveAccount,
		"rotate_count":   pool.rotateCount,
		"accounts":       pool.vault.Accounts,
	}
	_ = json.NewEncoder(w).Encode(out)
}

func main() {
	pool.load()

	if pool.vault.ActiveAccount == "" || len(pool.vault.Accounts) == 0 {
		log.Fatalf("[!] No accounts in pool. Run 'roxxpool import-current' or 'roxxpool add' first.")
	}

	log.Printf("═══════════════════════════════════════════════════")
	log.Printf("  ROXXPROXY — Transparent Failover Interceptor")
	log.Printf("  Listening: %s", listenAddr)
	log.Printf("  Active Account: %s", pool.vault.ActiveAccount)
	log.Printf("  Pool Size: %d accounts", len(pool.vault.Accounts))
	log.Printf("═══════════════════════════════════════════════════")

	// Print all accounts
	for name, acc := range pool.vault.Accounts {
		marker := "  "
		if name == pool.vault.ActiveAccount {
			marker = "→ "
		}
		log.Printf("  %s%s [%s]", marker, name, acc.Status)
	}
	log.Printf("═══════════════════════════════════════════════════")

	mux := http.NewServeMux()
	mux.HandleFunc("/__roxxproxy/status", statusHandler)
	mux.HandleFunc("/", handler)

	log.Printf("[*] Set ANTHROPIC_BASE_URL=http://%s or OPENAI_BASE_URL=http://%s/v1 in settings", listenAddr, listenAddr)
	if err := http.ListenAndServe(listenAddr, mux); err != nil {
		log.Fatalf("[!] Server error: %v", err)
	}
}

// SSE streaming pass-through handler
func sseHandler(w http.ResponseWriter, r *http.Request, bodyBytes []byte) {
	const maxRetries = 6

	flusher, ok := w.(http.Flusher)
	if !ok {
		http.Error(w, "streaming not supported", 500)
		return
	}

	for attempt := 0; attempt < maxRetries; attempt++ {
		outReq := cloneRequest(r, bodyBytes)
		outReq.RequestURI = ""

		tok := pool.activeToken()
		injectToken(outReq, tok)

		client := &http.Client{Timeout: 0}
		resp, err := client.Do(outReq)
		if err != nil {
			if attempt < maxRetries-1 {
				time.Sleep(300 * time.Millisecond)
				continue
			}
			http.Error(w, err.Error(), 502)
			return
		}
		defer resp.Body.Close()

		// If quota detected on first chunk — rotate and retry
		if resp.StatusCode == 429 {
			active := pool.vault.ActiveAccount
			log.Printf("[!] SSE 429 on '%s' — rotating...", active)
			pool.rotate(active)
			continue
		}

		// Pipe headers
		for k, vs := range resp.Header {
			for _, v := range vs {
				w.Header().Add(k, v)
			}
		}
		w.WriteHeader(resp.StatusCode)

		// Stream lines — check first 5 lines for quota errors
		scanner := bufio.NewScanner(resp.Body)
		lineCount := 0
		var preamble bytes.Buffer
		rotated := false

		for scanner.Scan() {
			line := scanner.Text()
			lineCount++

			if lineCount <= 5 && isExhausted(resp.StatusCode, []byte(line)) {
				active := pool.vault.ActiveAccount
				log.Printf("[!] SSE quota error in stream body on '%s' — rotating...", active)
				pool.rotate(active)
				rotated = true
				break
			}

			if lineCount <= 5 {
				preamble.WriteString(line + "\n")
			} else {
				if lineCount == 6 {
					// Flush preamble
					fmt.Fprint(w, preamble.String())
					flusher.Flush()
				}
				fmt.Fprintln(w, line)
				flusher.Flush()
			}
		}

		if !rotated {
			return
		}
	}
}

