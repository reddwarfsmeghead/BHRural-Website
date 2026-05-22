#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${APP_DIR:-/opt/sites/bh-rural-contracting}"
PUBLIC_DIR="${PUBLIC_DIR:-/var/www/sites/bhruralcontracting.com.au/public}"
NODE_BIN="${NODE_BIN:-/root/.local/node/bin}"

export PATH="$NODE_BIN:$PATH"
export SITE_URL="${SITE_URL:-https://bhruralcontracting.com.au}"

cd "$APP_DIR"
npm ci
npm run build

sudo mkdir -p "$PUBLIC_DIR"
sudo rsync -a --delete dist/ "$PUBLIC_DIR/"

echo "Deployed B & H Rural Contracting to $PUBLIC_DIR"
