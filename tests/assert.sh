#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

assert_eq() {
  local got="$1" want="$2" msg="${3:-}"
  if [[ "$got" != "$want" ]]; then
    printf 'ASSERT_EQ failed: got=%q want=%q %s\n' "$got" "$want" "$msg" >&2
    return 1
  fi
}

assert_contains() {
  local haystack="$1" needle="$2" msg="${3:-}"
  if [[ "$haystack" != *"$needle"* ]]; then
    printf 'ASSERT_CONTAINS failed: needle=%q not found. %s\n' "$needle" "$msg" >&2
    return 1
  fi
}

assert_status() {
  local got="$1" want="$2" msg="${3:-}"
  if [[ "$got" -ne "$want" ]]; then
    printf 'ASSERT_STATUS failed: got=%d want=%d %s\n' "$got" "$want" "$msg" >&2
    return 1
  fi
}
