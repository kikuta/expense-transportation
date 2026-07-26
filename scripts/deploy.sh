#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${APP_DIR:-/var/www/commute-calc}"

cd "$APP_DIR"
git pull --ff-only
.venv/bin/pip install -r requirements.txt
sudo systemctl restart commute-calc
sudo systemctl status commute-calc --no-pager -l
