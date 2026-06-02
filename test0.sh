

curl -sS -X POST "https://graph.facebook.com/v25.0/1282359731621152/feed" \
  --data-urlencode "message=Test post from Graph API" \
  --data-urlencode "access_token=$FACEBOOK_ACCESS_TOKEN"
