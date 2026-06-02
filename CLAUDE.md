# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

Shell scripts for posting to a Facebook Page via the Graph API (v25.0).

**Page ID:** `1282359731621152`

## Credentials

`facebook.keys` exports two env vars and is sourced automatically by the scripts:

- `FACEBOOK_USER_TOKEN` — user-level token
- `FACEBOOK_ACCESS_TOKEN` — page-level token used for posting and reading

## Scripts

| Script | Purpose |
|--------|---------|
| `post.sh` | Read stdin and post to Facebook |
| `test.sh` | One-shot POST with a hardcoded test message |
| `test0.sh` | Same, no error handling |
| `first_auto_post.sh` | Read an existing post by compound ID (`pageId_postId`) |

### post.sh

Reads stdin, posts it. No knowledge of where the text comes from.

```bash
echo "some text" | ./post.sh
some_generator | ./post.sh
```

## API Pattern

All calls hit `https://graph.facebook.com/v25.0/{PAGE_ID}/...` with the access token passed as `--data-urlencode "access_token=..."` (not in the Authorization header).
