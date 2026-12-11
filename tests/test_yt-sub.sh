#!/usr/bin/env bash
#
# test_yt-sub.sh — Comprehensive unit, mock, and live tests for scripts/yt-sub.sh
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_SCRIPT="${REPO_DIR}/scripts/yt-sub.sh"

PASSED=0
FAILED=0

# --- Test Assertion Helpers ----------------------------------------------------

assert_fails_with_code() {
  local desc="$1"
  local expected_code="$2"
  shift 2
  local actual_code=0

  set +e
  "$@" >/dev/null 2>&1
  actual_code=$?
  set -e

  if [[ $actual_code -eq $expected_code ]]; then
    echo "  [PASS] $desc"
    PASSED=$((PASSED + 1))
  else
    echo "  [FAIL] $desc (expected exit code $expected_code, got $actual_code)"
    FAILED=$((FAILED + 1))
  fi
}

assert_fails_with_message() {
  local desc="$1"
  local expected_code="$2"
  local expected_msg="$3"
  shift 3
  local actual_code=0
  local err_output=""
  local tmp_err
  tmp_err="$(mktemp)"

  set +e
  "$@" >/dev/null 2>"$tmp_err"
  actual_code=$?
  set -e
  err_output="$(cat "$tmp_err")"
  rm -f "$tmp_err"

  if [[ $actual_code -eq $expected_code ]] && echo "$err_output" | grep -qF "$expected_msg"; then
    echo "  [PASS] $desc"
    PASSED=$((PASSED + 1))
  else
    echo "  [FAIL] $desc (expected code $expected_code with msg '$expected_msg', got code $actual_code, err: '$err_output')"
    FAILED=$((FAILED + 1))
  fi
}

assert_live_download() {
  local desc="$1"
  local url="$2"
  local expected_srt="$3"
  local expected_json="$4"
  local tmp_dir
  tmp_dir="$(mktemp -d)"

  echo "  --> Executing live test: $desc..."
  set +e
  "$TARGET_SCRIPT" "$url" "$tmp_dir" >/dev/null 2>&1
  local exit_code=$?
  set -e

  if [[ $exit_code -ne 0 ]]; then
    echo "  [FAIL] $desc (script failed with exit code $exit_code)"
    FAILED=$((FAILED + 1))
    rm -rf "$tmp_dir"
    return
  fi

  if [[ ! -s "${tmp_dir}/${expected_srt}" ]]; then
    echo "  [FAIL] $desc (missing or empty expected subtitle file: ${expected_srt})"
    FAILED=$((FAILED + 1))
    rm -rf "$tmp_dir"
    return
  fi

  if [[ ! -s "${tmp_dir}/${expected_json}" ]]; then
    echo "  [FAIL] $desc (missing or empty expected metadata file: ${expected_json})"
    FAILED=$((FAILED + 1))
    rm -rf "$tmp_dir"
    return
  fi

  echo "  [PASS] $desc (produced ${expected_json} and ${expected_srt})"
  PASSED=$((PASSED + 1))
  rm -rf "$tmp_dir"
}

# --- Mock Environment Setup ---------------------------------------------------

MOCK_ROOT=""
MOCK_BIN=""

setup_mock_env() {
  MOCK_ROOT="$(mktemp -d)"
  MOCK_BIN="${MOCK_ROOT}/bin"
  mkdir -p "$MOCK_BIN"

  # Fast sleep mock (instantaneous execution)
  cat << 'EOF' > "${MOCK_BIN}/sleep"
#!/usr/bin/env bash
exit 0
EOF
  chmod +x "${MOCK_BIN}/sleep"

  # Configurable mock yt-dlp
  cat << 'EOF' > "${MOCK_BIN}/yt-dlp"
#!/usr/bin/env bash
set -euo pipefail

# Log all calls
if [[ -n "${MOCK_STATE_DIR:-}" ]] && [[ -d "${MOCK_STATE_DIR}" ]]; then
  echo "$*" >> "${MOCK_STATE_DIR}/calls.log"
fi

is_dump_json=false
for arg in "$@"; do
  if [[ "$arg" == "--dump-json" ]]; then
    is_dump_json=true
    break
  fi
done

# Branch 1: Metadata fetch
if [[ "$is_dump_json" == "true" ]]; then
  if [[ -f "${MOCK_STATE_DIR}/fail_meta" ]]; then
    echo "Simulated network failure fetching metadata" >&2
    exit 1
  fi
  if [[ -f "${MOCK_STATE_DIR}/meta.json" ]]; then
    cat "${MOCK_STATE_DIR}/meta.json"
  else
    cat << 'JSON'
{
  "id": "mock_default",
  "title": "Default Mock Video",
  "webpage_url": "https://www.youtube.com/watch?v=mock_default",
  "channel": "Channel",
  "uploader": "Uploader",
  "channel_id": "UC000",
  "duration": 100,
  "upload_date": "20260101",
  "description": "Desc",
  "tags": [],
  "categories": [],
  "chapters": [],
  "language": "en",
  "subtitles": {"en": [{"ext": "srt"}]},
  "automatic_captions": {}
}
JSON
  fi
  exit 0
fi

# Branch 2: Subtitle download
if [[ -f "${MOCK_STATE_DIR}/fail_subs_permanent" ]]; then
  echo "Simulated permanent subtitle download error" >&2
  exit 1
fi

if [[ -f "${MOCK_STATE_DIR}/fail_subs_count" ]]; then
  max_fails="$(cat "${MOCK_STATE_DIR}/fail_subs_count")"
  attempt=0
  if [[ -f "${MOCK_STATE_DIR}/subs_attempt" ]]; then
    attempt="$(cat "${MOCK_STATE_DIR}/subs_attempt")"
  fi
  attempt=$((attempt + 1))
  echo "$attempt" > "${MOCK_STATE_DIR}/subs_attempt"
  if [[ $attempt -le $max_fails ]]; then
    echo "Simulated HTTP 429 rate limit error (attempt $attempt)" >&2
    exit 1
  fi
fi

if [[ -f "${MOCK_STATE_DIR}/skip_srt" ]]; then
  exit 0
fi

# Parse sub-lang and output template
sub_lang=""
output_tmpl=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --sub-lang) sub_lang="$2"; shift 2 ;;
    --output) output_tmpl="$2"; shift 2 ;;
    *) shift ;;
  esac
done

prefix="${output_tmpl%%.*}"
[[ -z "$prefix" ]] && prefix="mock_vid"
srt_file="${prefix}.${sub_lang}.srt"

echo "1" > "$srt_file"
echo "00:00:00,000 --> 00:00:02,000" >> "$srt_file"
echo "Mock subtitle line" >> "$srt_file"
exit 0
EOF
  chmod +x "${MOCK_BIN}/yt-dlp"
}

teardown_mock_env() {
  if [[ -n "$MOCK_ROOT" ]] && [[ -d "$MOCK_ROOT" ]]; then
    rm -rf "$MOCK_ROOT"
  fi
}

echo "Running comprehensive tests for yt-sub.sh..."

# ==============================================================================
# Group 1: CLI Arguments & Input Validation (US-0006)
# ==============================================================================
echo "--- Group 1: CLI Arguments & Input Validation ---"

# Test 1: No arguments
assert_fails_with_code "Fails when no arguments provided" 1 "$TARGET_SCRIPT"

# Test 2: Unknown option -z
assert_fails_with_message "Fails on unknown option -z with diagnostic" 1 \
  "ERROR: unknown option -z" "$TARGET_SCRIPT" -z "https://www.youtube.com/watch?v=12345"

# Test 3: Option -b requires an argument
assert_fails_with_message "Fails when option -b has no argument" 1 \
  "ERROR: option -b requires an argument" "$TARGET_SCRIPT" -b

# Test 4: Non-URL argument
assert_fails_with_message "Fails when URL argument is invalid" 1 \
  "ERROR: argument does not look like a URL" "$TARGET_SCRIPT" "not-a-valid-url"

# Test 5: Non-http/https protocol
assert_fails_with_message "Fails when URL protocol is not http/https" 1 \
  "ERROR: argument does not look like a URL" "$TARGET_SCRIPT" "ftp://youtube.com/watch?v=123"

# Test 6: Missing yt-dlp dependency
assert_fails_with_message "Fails when yt-dlp is missing" 1 \
  "ERROR: yt-dlp not found" env PATH="/usr/bin:/bin" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=123"

# Test 7: Missing jq dependency
TMP_NO_JQ="$(mktemp -d)"
ln -s /opt/homebrew/bin/yt-dlp "$TMP_NO_JQ/yt-dlp"
ln -s /bin/bash "$TMP_NO_JQ/bash"
ln -s /bin/sh "$TMP_NO_JQ/sh"
ln -s /bin/mkdir "$TMP_NO_JQ/mkdir"
ln -s /bin/rm "$TMP_NO_JQ/rm"
ln -s /usr/bin/env "$TMP_NO_JQ/env"
assert_fails_with_message "Fails when jq is missing" 1 \
  "ERROR: jq not found" env PATH="$TMP_NO_JQ" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=123"
rm -rf "$TMP_NO_JQ"

# ==============================================================================
# Group 2: Metadata Extraction & Output Directory (US-0007)
# ==============================================================================
echo "--- Group 2: Metadata Extraction & Output Directory ---"
setup_mock_env

# Test 8: Metadata fetch failure handled with exit code 1
MOCK_STATE="$(mktemp -d)"
touch "$MOCK_STATE/fail_meta"
export MOCK_STATE_DIR="$MOCK_STATE"
assert_fails_with_message "Fails when metadata fetch returns non-zero" 1 \
  "ERROR: failed to fetch metadata" env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=fail_vid" "$MOCK_STATE"
rm -rf "$MOCK_STATE"

# Test 9: Metadata extraction produces curated JSON schema
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{
  "id": "schema_vid",
  "title": "Schema Test Title",
  "webpage_url": "https://www.youtube.com/watch?v=schema_vid",
  "channel": "Test Channel",
  "uploader": "Test Uploader",
  "channel_id": "UC_TEST",
  "duration": 250,
  "upload_date": "20260201",
  "description": "Comprehensive description",
  "tags": ["testing", "bash"],
  "categories": ["Education"],
  "chapters": [{"title": "Intro", "start_time": 0}],
  "language": "en",
  "subtitles": {"en": [{"ext": "srt"}]},
  "automatic_captions": {}
}
EOF
export MOCK_STATE_DIR="$MOCK_STATE"
set +e
env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=schema_vid" "$MOCK_STATE" >/dev/null 2>&1
CODE=$?
set -e
SLIM_JSON="${MOCK_STATE}/schema_vid.json"
if [[ $CODE -eq 0 ]] && [[ -f "$SLIM_JSON" ]] && jq -e '.id == "schema_vid" and .title == "Schema Test Title" and .channel == "Test Channel" and .language == "en" and .duration == 250' "$SLIM_JSON" >/dev/null 2>&1; then
  echo "  [PASS] Curated metadata JSON created matching required schema"
  PASSED=$((PASSED + 1))
else
  echo "  [FAIL] Curated metadata JSON missing or invalid schema"
  FAILED=$((FAILED + 1))
fi
rm -rf "$MOCK_STATE"

# Test 10: Custom output directory is created via mkdir -p and populated
MOCK_STATE="$(mktemp -d)"
CUSTOM_OUT="${MOCK_STATE}/nested/custom/outdir"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{
  "id": "outdir_vid",
  "title": "Outdir Test",
  "language": "en",
  "subtitles": {"en": [{"ext": "srt"}]},
  "automatic_captions": {}
}
EOF
export MOCK_STATE_DIR="$MOCK_STATE"
set +e
env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=outdir_vid" "$CUSTOM_OUT" >/dev/null 2>&1
CODE=$?
set -e
if [[ $CODE -eq 0 ]] && [[ -f "${CUSTOM_OUT}/outdir_vid.json" ]] && [[ -f "${CUSTOM_OUT}/outdir_vid-en.srt" ]]; then
  echo "  [PASS] Custom output directory created and artifacts generated inside"
  PASSED=$((PASSED + 1))
else
  echo "  [FAIL] Custom output directory creation or artifact placement failed"
  FAILED=$((FAILED + 1))
fi
rm -rf "$MOCK_STATE"

# ==============================================================================
# Group 3: Browser Session Cookies (US-0009)
# ==============================================================================
echo "--- Group 3: Browser Session Cookies Delegation ---"

# Test 11: -b chrome passes --cookies-from-browser chrome to yt-dlp invocations
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{
  "id": "cookie_test",
  "title": "Cookie Test",
  "language": "en",
  "subtitles": {"en": [{"ext": "srt"}]},
  "automatic_captions": {}
}
EOF
export MOCK_STATE_DIR="$MOCK_STATE"
set +e
env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" -b chrome "https://www.youtube.com/watch?v=cookie_test" "$MOCK_STATE" >/dev/null 2>&1
CODE=$?
set -e
CALLS_LOG="${MOCK_STATE}/calls.log"
if [[ $CODE -eq 0 ]] && grep -q -- "--cookies-from-browser chrome.*--dump-json" "$CALLS_LOG" && grep -q -- "--cookies-from-browser chrome.*--write-subs" "$CALLS_LOG"; then
  echo "  [PASS] Option -b delegates cookies-from-browser to all yt-dlp calls"
  PASSED=$((PASSED + 1))
else
  echo "  [FAIL] Option -b failed to pass cookies-from-browser correctly"
  FAILED=$((FAILED + 1))
fi
rm -rf "$MOCK_STATE"

# ==============================================================================
# Group 4: Subtitle Selection Precedence & Error Boundaries (US-0008)
# ==============================================================================
echo "--- Group 4: Subtitle Selection Precedence & Boundaries ---"

run_sub_precedence_test() {
  local desc="$1"
  local json_payload="$2"
  local expected_srt="$3"
  local expected_code="${4:-0}"

  local state_dir
  state_dir="$(mktemp -d)"
  export MOCK_STATE_DIR="$state_dir"
  echo "$json_payload" > "$state_dir/meta.json"

  set +e
  env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=sub_vid" "$state_dir" >/dev/null 2>&1
  local code=$?
  set -e

  if [[ $code -ne $expected_code ]]; then
    echo "  [FAIL] $desc (expected code $expected_code, got $code)"
    FAILED=$((FAILED + 1))
  elif [[ -n "$expected_srt" ]] && [[ ! -f "${state_dir}/${expected_srt}" ]]; then
    echo "  [FAIL] $desc (missing expected subtitle file: ${expected_srt})"
    FAILED=$((FAILED + 1))
  else
    echo "  [PASS] $desc"
    PASSED=$((PASSED + 1))
  fi
  rm -rf "$state_dir"
}

# Test 12: Exact match on original language
run_sub_precedence_test "Author exact language match (es)" \
  '{"id":"sub_vid","title":"T","language":"es","subtitles":{"es":[{"ext":"srt"}],"en":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-es.srt"

# Test 13: Base match on original language (pt for pt-BR)
run_sub_precedence_test "Author base language match (pt for pt-BR)" \
  '{"id":"sub_vid","title":"T","language":"pt-BR","subtitles":{"pt":[{"ext":"srt"}],"en":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-pt.srt"

# Test 14: Prefix match on original language (pt-BR for pt)
run_sub_precedence_test "Author prefix language match (pt-BR for pt)" \
  '{"id":"sub_vid","title":"T","language":"pt","subtitles":{"pt-BR":[{"ext":"srt"}],"en":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-pt-BR.srt"

# Test 15: Fallback to en
run_sub_precedence_test "Author fallback to English (en)" \
  '{"id":"sub_vid","title":"T","language":"ja","subtitles":{"fr":[{"ext":"srt"}],"en":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-en.srt"

# Test 16: Fallback to pl
run_sub_precedence_test "Author fallback to Polish (pl)" \
  '{"id":"sub_vid","title":"T","language":"ja","subtitles":{"fr":[{"ext":"srt"}],"pl":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-pl.srt"

# Test 17: Fallback to first available
run_sub_precedence_test "Author fallback to first available language (fr)" \
  '{"id":"sub_vid","title":"T","language":"ja","subtitles":{"fr":[{"ext":"srt"}],"it":[{"ext":"srt"}]},"automatic_captions":{}}' \
  "sub_vid-fr.srt"

# Test 18: Automatic captions original language
run_sub_precedence_test "Automatic captions matching original language (en)" \
  '{"id":"sub_vid","title":"T","language":"en","subtitles":{},"automatic_captions":{"en":[{"ext":"srt"}]}}' \
  "sub_vid-en.srt"

# Test 19: Graceful exit 0 when no subtitles or automatic captions exist
run_sub_precedence_test "Exits cleanly with code 0 when video has no subtitles" \
  '{"id":"sub_vid","title":"T","language":"de","subtitles":{},"automatic_captions":{}}' \
  "" 0

# Test 20: Subtitle download recovers after transient failure (retry test)
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{"id":"retry_vid","title":"T","language":"en","subtitles":{"en":[{"ext":"srt"}]},"automatic_captions":{}}
EOF
echo "2" > "$MOCK_STATE/fail_subs_count"
export MOCK_STATE_DIR="$MOCK_STATE"
set +e
env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=retry_vid" "$MOCK_STATE" >/dev/null 2>&1
CODE=$?
set -e
if [[ $CODE -eq 0 ]] && [[ -f "${MOCK_STATE}/retry_vid-en.srt" ]]; then
  echo "  [PASS] Subtitle download retries and recovers after transient 429 errors"
  PASSED=$((PASSED + 1))
else
  echo "  [FAIL] Subtitle download retry mechanism failed"
  FAILED=$((FAILED + 1))
fi
rm -rf "$MOCK_STATE"

# Test 21: Subtitle download failure after 5 attempts exits 1
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{"id":"fail_vid","title":"T","language":"en","subtitles":{"en":[{"ext":"srt"}]},"automatic_captions":{}}
EOF
touch "$MOCK_STATE/fail_subs_permanent"
export MOCK_STATE_DIR="$MOCK_STATE"
assert_fails_with_message "Fails after exhausting 5 retry attempts" 1 \
  "ERROR: subtitle download failed after 5 attempts" \
  env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=fail_vid" "$MOCK_STATE"
rm -rf "$MOCK_STATE"

# Test 22: Expected subtitle file missing triggers error
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{"id":"missing_vid","title":"T","language":"en","subtitles":{"en":[{"ext":"srt"}]},"automatic_captions":{}}
EOF
touch "$MOCK_STATE/skip_srt"
export MOCK_STATE_DIR="$MOCK_STATE"
assert_fails_with_message "Fails when expected subtitle file is missing after download" 1 \
  "ERROR: expected subtitle file not found" \
  env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=missing_vid" "$MOCK_STATE"
rm -rf "$MOCK_STATE"

# Test 22b: Video ID starting with '-' and '_' (e.g. -_aZAt5TOSo) succeeds cleanly
MOCK_STATE="$(mktemp -d)"
cat << 'EOF' > "$MOCK_STATE/meta.json"
{"id":"-_aZAt5TOSo","title":"Dash Underscore Video","language":"en","subtitles":{"en":[{"ext":"srt"}]},"automatic_captions":{}}
EOF
export MOCK_STATE_DIR="$MOCK_STATE"
set +e
env PATH="${MOCK_BIN}:$PATH" "$TARGET_SCRIPT" "https://www.youtube.com/watch?v=-_aZAt5TOSo" "$MOCK_STATE" >/dev/null 2>&1
CODE=$?
set -e
if [[ $CODE -eq 0 ]] && [[ -f "${MOCK_STATE}/-_aZAt5TOSo.json" ]] && [[ -f "${MOCK_STATE}/-_aZAt5TOSo-en.srt" ]] && [[ ! -f "${MOCK_STATE}/-_aZAt5TOSo.BIG.json" ]]; then
  echo "  [PASS] Handles video ID starting with '-' and '_' (-_aZAt5TOSo)"
  PASSED=$((PASSED + 1))
else
  echo "  [FAIL] Failed handling video ID starting with '-' and '_' (exit code $CODE)"
  FAILED=$((FAILED + 1))
fi
rm -rf "$MOCK_STATE"

teardown_mock_env

# ==============================================================================
# Group 5: Live Integration Downloads (US-0011)
# ==============================================================================
echo "--- Group 5: Live Video Integration Downloads ---"

# Test 23: Live Polish video subtitle download (expects *-pl.srt and *.json)
assert_live_download "Live download for Polish video (8t914NVon6s)" \
  "https://www.youtube.com/watch?v=8t914NVon6s" \
  "8t914NVon6s-pl.srt" \
  "8t914NVon6s.json"

# Test 24: Live English video subtitle download (expects *-en.srt and *.json)
assert_live_download "Live download for English video (mP8topQl1l8)" \
  "https://www.youtube.com/watch?v=mP8topQl1l8" \
  "mP8topQl1l8-en.srt" \
  "mP8topQl1l8.json"

echo "----------------------------------------"
echo "Results: $PASSED passed, $FAILED failed."

if [[ $FAILED -gt 0 ]]; then
  exit 1
fi
exit 0
