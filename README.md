# Poster

Minimal shell scripts for posting to a Facebook Page via the Graph API.

## Usage

```bash
echo "some text" | ./post.sh
some_generator | ./post.sh
```

## Setup

Copy `facebook.keys.example` to `facebook.keys` and fill in your tokens:

```bash
cp facebook.keys.example facebook.keys
# edit facebook.keys
```

## Scripts

| Script | Purpose |
|--------|---------|
| `post.sh` | Read stdin and post to Facebook |
| `test.sh` | One-shot POST with a hardcoded test message |
| `first_auto_post.sh` | Read an existing post by compound ID |

## API

Facebook Graph API v25.0. Page ID is set in each script.
