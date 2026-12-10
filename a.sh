#!/usr/bin/env bash
set -euo pipefail

USERNAME="va1452"
PASSWORD="Rilando331az@"
OUT_DIR="free-configs"
ZIP_FILE="free-configs.zip"

mkdir -p "$OUT_DIR"

# Ambil daftar server gratis
./protonvpn --username "$USERNAME" --password "$PASSWORD" \
  --list-servers --free-only --json > free-servers.json

# Unduh config untuk setiap server
jq -r '.[].name' free-servers.json | while read -r server; do
  safe_name="${server//#/_}"
  echo "Mengunduh: $server -> $OUT_DIR/$safe_name.conf"
  ./protonvpn --username "$USERNAME" --password "$PASSWORD" \
    --server "$server" --no-save --output "$OUT_DIR/$safe_name.conf"
done

# Buat zip
rm -f "$ZIP_FILE"
zip -r "$ZIP_FILE" "$OUT_DIR"
echo "Selesai. File zip: $ZIP_FILE"
