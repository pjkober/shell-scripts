#!/usr/bin/env bash
#
# yt-sub.sh — Downloads JSON metadata + SRT subtitles for a single YouTube video.
#
# Logic:
#   1. Fetch full JSON metadata (one request) -> <id>.BIG.json
#   2. Pick ONE subtitle track (author-provided if it exists, otherwise
#      automatic captions), choosing its language by priority:
#        original video language -> en -> pl -> first available
#      -> <id>-<lang>.srt
#
# Usage:
#   ./yt-sub.sh [-b browser] "https://www.youtube.com/watch?v=Ym1-di03qvo" [output_dir]
#
# Options:
#   -b <browser>   Reuse cookies from an installed browser (chrome, firefox,
#                  safari, brave, edge...) via yt-dlp's --cookies-from-browser.
#                  Recommended if you hit HTTP 429 (Too Many Requests) often.
#
# Requirements:
#   - yt-dlp (brew install yt-dlp)
#   - jq (brew install jq)
#   - curl-cffi (python3 -m pip install --user --break-system-packages curl-cffi; recommended for yt-dlp browser impersonation)
#
# Note on HTTP 429 (Too Many Requests):
# YouTube heavily rate-limits automatic captions that get auto-TRANSLATED into
# a language different from the video's original spoken language. Manual
# subtitles and original-language automatic captions are NOT affected
# (confirmed by a yt-dlp maintainer: https://github.com/yt-dlp/yt-dlp/issues/13831).
# This script therefore prefers the video's original language for automatic
# captions over a hardcoded "en" — this avoids most 429s entirely, no retrying
# needed. It still retries up to 5 times with backoff as a fallback for the
# remaining cases (e.g. when "en" translation is unavoidable). If you still
# hit 429 often, pass -b <browser> to reuse a logged-in session, e.g.:
#   ./yt-sub.sh -b chrome "https://www.youtube.com/watch?v=Ym1-di03qvo"
#
set -euo pipefail

# --- Arguments -----------------------------------------------------------------
BROWSER=""

usage() {
  echo "Usage: $0 [-b browser] <youtube_url> [output_dir]" >&2
  exit 1
}

while getopts ":b:" opt; do
  case "$opt" in
    b) BROWSER="$OPTARG" ;;
    \?) echo "ERROR: unknown option -$OPTARG" >&2; usage ;;
    :) echo "ERROR: option -$OPTARG requires an argument" >&2; usage ;;
  esac
done
shift $((OPTIND - 1))

if [[ $# -lt 1 ]]; then
  usage
fi

URL="$1"
OUT_DIR="${2:-.}"

# --- Cookies option, shared by every yt-dlp call below --------------------------
COOKIE_OPTS=()
if [[ -n "$BROWSER" ]]; then
  COOKIE_OPTS=(--cookies-from-browser "$BROWSER")
  echo "==> Using cookies from browser: $BROWSER"
fi

# --- Basic sanity check on the URL argument -------------------------------------
if [[ ! "$URL" =~ ^https?:// ]]; then
  echo "ERROR: argument does not look like a URL: '$URL'" >&2
  echo "Hint: did you forget to quote it? Example:" >&2
  echo "  $0 \"https://www.youtube.com/watch?v=VIDEO_ID\"" >&2
  exit 1
fi

# --- Dependencies ----------------------------------------------------------------
command -v yt-dlp >/dev/null 2>&1 || { echo "ERROR: yt-dlp not found (brew install yt-dlp)" >&2; exit 1; }
command -v jq     >/dev/null 2>&1 || { echo "ERROR: jq not found (brew install jq)" >&2; exit 1; }

mkdir -p -- "$OUT_DIR"
cd -- "$OUT_DIR"

# --- Step 1: one request -> full JSON, then extract id from it -----------------
echo "==> Fetching metadata..."
TMP_JSON="$(mktemp ./.tmp-XXXXXX.json)"
trap 'rm -f -- "$TMP_JSON"' EXIT

if ! yt-dlp ${COOKIE_OPTS[@]+"${COOKIE_OPTS[@]}"} --skip-download --dump-json "$URL" > "$TMP_JSON" 2>/tmp/yt-dlp-err.log; then
  echo "ERROR: failed to fetch metadata. Log:" >&2
  cat /tmp/yt-dlp-err.log >&2
  exit 1
fi

VIDEO_ID="$(jq -r '.id' -- "$TMP_JSON")"
BIG_JSON="${VIDEO_ID}.BIG.json"
mv -- "$TMP_JSON" "$BIG_JSON"
trap - EXIT

echo "    Video ID: $VIDEO_ID"
echo "    Saved BIG JSON: $BIG_JSON"

# --- Step 1b: create slim JSON (only useful fields) -----------------------------
SLIM_JSON="${VIDEO_ID}.json"

jq '{
  id, title, webpage_url, channel, uploader, channel_id,
  duration, upload_date, description, tags, categories, chapters,
  language,
  subtitles,
  automatic_captions: (
    .automatic_captions
    | with_entries(select(.key | test("^(en|pl)$")))
    | map_values(map(select(.ext == "srt")))
  )
}' -- "$BIG_JSON" > "$SLIM_JSON"

echo "    Slim JSON: $SLIM_JSON"

# remove BIG JSON
rm -f -- "$BIG_JSON"
echo "    Removed BIG JSON"

# --- Step 2: check subtitle availability ----------------------------------------
HAS_AUTHOR_SUBS="$(jq -r '(.subtitles // {}) | length > 0' -- "$SLIM_JSON")"
AUTHOR_LANGS="$(jq -r '(.subtitles // {}) | keys | join(",")' -- "$SLIM_JSON")"
AUTO_LANGS="$(jq -r '(.automatic_captions // {}) | keys | join(",")' -- "$SLIM_JSON")"
ORIG_LANG="$(jq -r '.language // empty' -- "$SLIM_JSON")"
ORIG_BASE="${ORIG_LANG%%-*}"

echo "    Author subtitles: $HAS_AUTHOR_SUBS ${AUTHOR_LANGS:+(${AUTHOR_LANGS})}"
echo "    Original video language: ${ORIG_LANG:-unknown}"

# that starts with the base ("pt-BR", "pt-PT", ...) — any of these is still the
# untranslated original track, just under a different-looking key.
#
# Priority: original language (exact/base/prefix) -> en -> pl -> first available.
SUB_TYPE=""
SUB_LANG=""

pick_lang() {
  local langs="$1"
  local list
  list="$(echo "$langs" | tr ',' '\n')"

  # 1) exact match on the original language code
  if [[ -n "$ORIG_LANG" ]] && echo "$list" | grep -qx -- "$ORIG_LANG"; then
    echo "$ORIG_LANG"; return
  fi

  # 2) base code match (e.g. "pt" for "pt-BR")
  if [[ -n "$ORIG_BASE" ]] && echo "$list" | grep -qx -- "$ORIG_BASE"; then
    echo "$ORIG_BASE"; return
  fi

  # 3) any code starting with the base ("pt-BR", "pt-PT", ...)
  local prefix_match
  prefix_match="$(echo "$list" | grep -i -- "^${ORIG_BASE}-" | head -n1)"
  if [[ -n "$prefix_match" ]]; then
    echo "$prefix_match"; return
  fi

  # 4) en / pl
  for pref in en pl; do
    if echo "$list" | grep -qx -- "$pref"; then
      echo "$pref"; return
    fi
  done

  # 5) nothing preferred matched -> fall back to the first one listed
  echo "$langs" | cut -d',' -f1
}

if [[ "$HAS_AUTHOR_SUBS" == "true" ]]; then
  SUB_TYPE="author"
  SUB_LANG="$(pick_lang "$AUTHOR_LANGS")"
else
  SUB_TYPE="auto"
  if [[ -z "$AUTO_LANGS" ]]; then
    echo "WARNING: no author subtitles and no automatic captions at all for $VIDEO_ID — skipping subtitle download" >&2
    exit 0
  fi
  SUB_LANG="$(pick_lang "$AUTO_LANGS")"
fi

echo "==> Selected: $SUB_TYPE / language: $SUB_LANG"

sleep 2

# --- Step 4: download subtitles as SRT (with retry on HTTP 429) ----------------
OUT_TEMPLATE="${VIDEO_ID}.%(ext)s"
MAX_ATTEMPTS=5
ATTEMPT=1
BACKOFF=5

download_subs() {
  if [[ "$SUB_TYPE" == "author" ]]; then
    yt-dlp ${COOKIE_OPTS[@]+"${COOKIE_OPTS[@]}"} --skip-download --write-subs --no-write-auto-subs \
      --sub-lang "$SUB_LANG" --sub-format srt \
      --sleep-requests 1 --retries 3 \
      --output "$OUT_TEMPLATE" "$URL"
  else
    yt-dlp ${COOKIE_OPTS[@]+"${COOKIE_OPTS[@]}"} --skip-download --write-auto-subs --no-write-subs \
      --sub-lang "$SUB_LANG" --sub-format srt \
      --sleep-requests 1 --retries 3 \
      --output "$OUT_TEMPLATE" "$URL"
  fi
}

until download_subs; do
  if [[ $ATTEMPT -ge $MAX_ATTEMPTS ]]; then
    echo "ERROR: subtitle download failed after $MAX_ATTEMPTS attempts (likely still rate-limited)." >&2
    exit 1
  fi
  echo "WARNING: download attempt $ATTEMPT failed (possibly HTTP 429). Retrying in ${BACKOFF}s..." >&2
  sleep "$BACKOFF"
  ATTEMPT=$((ATTEMPT + 1))
  BACKOFF=$((BACKOFF * 2))
done

# --- Step 5: rename to the <id>-<lang>.srt convention ---------------------------
SRC="${VIDEO_ID}.${SUB_LANG}.srt"
DST="${VIDEO_ID}-${SUB_LANG}.srt"

if [[ -f "$SRC" ]]; then
  mv -- "$SRC" "$DST"
  echo "    Saved: $DST"
else
  echo "ERROR: expected subtitle file not found: $SRC" >&2
  exit 1
fi

echo "==> Done: $SLIM_JSON + $DST"
echo ""
