#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

# shellcheck source=tests/test_helper.sh
. "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)/test_helper.sh"
# shellcheck source=tests/assert.sh
. "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)/assert.sh"

test_caps_for_3_2() {
  run_sc_caps 3 2 --debug-caps
  assert_status "$SC_STATUS" 0 "--debug-caps should exit 0"
  assert_contains "$SC_OUT" "cap_mapfile=false" "Bash 3.2 should not have mapfile"
  assert_contains "$SC_OUT" "cap_assoc_arrays=false" "Bash 3.2 should not have assoc arrays"
}

test_caps_for_5_2() {
  run_sc_caps 5 2 --debug-caps
  assert_status "$SC_STATUS" 0 "--debug-caps should exit 0"
  assert_contains "$SC_OUT" "cap_mapfile=true" "Bash 5.2 should have mapfile"
  assert_contains "$SC_OUT" "cap_assoc_arrays=true" "Bash 5.2 should have assoc arrays"
}

test_bash_at_least_boundaries() {
  run_sc_caps 4 0 --debug-caps
  assert_contains "$SC_OUT" "cap_mapfile=true" "Bash 4.0 boundary should enable mapfile"

  run_sc_caps 3 9 --debug-caps
  assert_contains "$SC_OUT" "cap_mapfile=false" "Bash 3.x should not enable mapfile"
}

main() {
  test_caps_for_3_2
  test_caps_for_5_2
  test_bash_at_least_boundaries
  printf 'sprint0_caps: OK\n'
}

main "$@"
