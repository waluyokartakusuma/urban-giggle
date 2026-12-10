#!/usr/bin/env bash
PW='Rilando331az@'
USER_PROTON='va1452'

mkdir -p free-configs

protonvpn-wg-confgen --username "$USER_PROTON" --password "$PW" \
  --list-servers --free-only --json > free-servers.json

jq -r '.[].name' free-servers.json | while read -r server; do
  protonvpn-wg-confgen --username "$USER_PROTON" --password "$PW" \
    --server "$server" --no-save \
    --output "free-configs/${server//#/_}.conf"
done
