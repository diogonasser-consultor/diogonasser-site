#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KEY="cdaa322fc64b660cc6ec5acdb825f8f6"
HOST="diogonasser.pt"
KEY_LOCATION="https://${HOST}/${KEY}.txt"
mapfile -t URLS < <(grep -oP '(?<=<loc>)[^<]+' "$ROOT/sitemap.xml")
payload=$(python3 - "$HOST" "$KEY" "$KEY_LOCATION" "${URLS[@]}" <<'PY'
import json, sys
host, key, loc = sys.argv[1:4]
urls = sys.argv[4:]
print(json.dumps({"host": host, "key": key, "keyLocation": loc, "urlList": urls}))
PY
)
curl -sS -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  --data "$payload"
echo
echo "Enviados ${#URLS[@]} URLs para o IndexNow."
