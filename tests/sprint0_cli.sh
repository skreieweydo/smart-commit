#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

# shellcheck source=tests/test_helper.sh
. "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)/test_helper.sh"
# shellcheck source=tests/assert.sh
. "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)/assert.sh"

test_help() {
  run_sc --help
  assert_status "$SC_STATUS" 0 "--help should exit 0"
  assert_contains "$SC_OUT" "Usage:" "--help should print usage"
}

test_version() {
  run_sc --version
  assert_status "$SC_STATUS" 0 "--version should exit 0"
  assert_contains "$SC_OUT" "sprint0" "--version should include sprint tag"
}

test_unknown_flag() {
  run_sc --nope
  assert_status "$SC_STATUS" 2 "unknown flag should exit 2"
  assert_contains "$SC_ERR" "Unknown option" "should complain about unknown option"
}

main() {
  test_help
  test_version
  test_unknown_flag
  printf 'sprint0_cli: OK\n'
}

main "$@"
