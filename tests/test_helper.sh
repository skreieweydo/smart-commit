#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
SC="${ROOT_DIR}/smart-commit.sh"

run_sc() {
  # Captures stdout, stderr, and exit status into globals:
  #   SC_OUT, SC_ERR, SC_STATUS
  local tmp_out tmp_err
  tmp_out="$(mktemp)"
  tmp_err="$(mktemp)"
  set +e
  "${SC}" "$@" >"$tmp_out" 2>"$tmp_err"
  SC_STATUS=$?
  set -e
  SC_OUT="$(cat "$tmp_out")"
  SC_ERR="$(cat "$tmp_err")"
  rm -f "$tmp_out" "$tmp_err"
}

run_sc_caps() {
  # usage: run_sc_caps MAJOR MINOR [args...]
  local major="$1" minor="$2"
  shift 2 || true

  local tmp_out tmp_err
  tmp_out="$(mktemp)"
  tmp_err="$(mktemp)"
  set +e
  env \
    SMART_COMMIT_TEST_BASH_MAJOR="$major" \
    SMART_COMMIT_TEST_BASH_MINOR="$minor" \
    "${SC}" "$@" >"$tmp_out" 2>"$tmp_err"
  SC_STATUS=$?
  set -e
  SC_OUT="$(cat "$tmp_out")"
  SC_ERR="$(cat "$tmp_err")"
  rm -f "$tmp_out" "$tmp_err"
}
