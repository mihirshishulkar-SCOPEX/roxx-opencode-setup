#!/usr/bin/env bash
# Cron/systemd entrypoint — delegates to the installed open-session.sh
exec bash "$HOME/.roxx-slave/scripts/open-session.sh"
