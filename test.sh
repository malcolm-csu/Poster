#!/usr/bin/env bash
set -euo pipefail

PAGE_ID="1282359731621152"
MESSAGE="Test post from Graph API"

: "${FACEBOOK_ACCESS_TOKEN:?FACEBOOK_ACCESS_TOKEN is not set}"

curl -sS -X POST "https://graph.facebook.com/v25.0/${PAGE_ID}/feed" \
  --data-urlencode "message=${MESSAGE}" \
  --data-urlencode "access_token=${FACEBOOK_ACCESS_TOKEN}"
echo
