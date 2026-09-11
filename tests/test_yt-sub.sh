#!/usr/bin/env bash
#
# test_yt-sub.sh — Automated and live tests for scripts/yt-sub.sh
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_SCRIPT="${REPO_DIR}/scripts/yt-sub.sh"

PASSED=0
FAILED=0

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

echo "Running tests for yt-sub.sh..."

# Test 1: No arguments should fail with exit code 1
assert_fails_with_code "Fails when no arguments provided" 1 "$TARGET_SCRIPT"

# Test 2: Invalid option flag should fail with exit code 1
assert_fails_with_code "Fails on unknown option -z" 1 "$TARGET_SCRIPT" -z "https://www.youtube.com/watch?v=12345"

# Test 3: Non-URL argument should fail with exit code 1
assert_fails_with_code "Fails when URL argument is invalid" 1 "$TARGET_SCRIPT" "not-a-valid-url"

# Test 4: Live Polish video subtitle download (expects *-pl.srt and *.json)
assert_live_download "Live download for Polish video (8t914NVon6s)" \
  "https://www.youtube.com/watch?v=8t914NVon6s" \
  "8t914NVon6s-pl.srt" \
  "8t914NVon6s.json"

# Test 5: Live English video subtitle download (expects *-en.srt and *.json)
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
