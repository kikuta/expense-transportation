#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${APP_DIR:-/var/www/commute-calc}"
SERVICE_FILE="/etc/systemd/system/commute-calc.service"
NGINX_CONF="/etc/nginx/sites-available/commute-calc"

if [[ $EUID -ne 0 ]]; then
  echo "Run as root: sudo bash scripts/install_ubuntu.sh"
  exit 1
fi

cp "$APP_DIR/deploy/commute-calc.service" "$SERVICE_FILE"
systemctl daemon-reload
systemctl enable --now commute-calc

cp "$APP_DIR/deploy/nginx-commute-calc.conf" "$NGINX_CONF"
ln -sf "$NGINX_CONF" /etc/nginx/sites-enabled/commute-calc
nginx -t && systemctl reload nginx

echo "Installed. DNS for commute-calc.kilabo.jp must point at this server, then run:"
echo "  sudo certbot --nginx -d commute-calc.kilabo.jp"
