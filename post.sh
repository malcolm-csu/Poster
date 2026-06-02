#!/usr/bin/env bash
# Read stdin and post it to Facebook.
# Usage: echo "some text" | ./post.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/facebook.keys"

PAGE_ID="1282359731621152"

MESSAGE="$(cat -)"

[[ -n "$MESSAGE" ]] || { echo "ERROR: no input" >&2; exit 1; }

curl -sS -X POST "https://graph.facebook.com/v25.0/${PAGE_ID}/feed" \
  --data-urlencode "message=${MESSAGE}" \
  --data-urlencode "access_token=${FACEBOOK_ACCESS_TOKEN}"
echo
