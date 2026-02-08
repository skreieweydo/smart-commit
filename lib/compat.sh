#!/usr/bin/env bash

is_bash() {
  [[ -n "${BASH_VERSION-}" ]]
}

bash_major() {
  if [[ -n "${SMART_COMMIT_TEST_BASH_MAJOR-}" ]]; then
    printf '%s\n' "${SMART_COMMIT_TEST_BASH_MAJOR}"
    return 0
  fi
  printf '%s\n' "${BASH_VERSINFO[0]:-0}"
}

bash_minor() {
  if [[ -n "${SMART_COMMIT_TEST_BASH_MINOR-}" ]]; then
    printf '%s\n' "${SMART_COMMIT_TEST_BASH_MINOR}"
    return 0
  fi
  printf '%s\n' "${BASH_VERSINFO[1]:-0}"
}

bash_at_least() {
  # usage: bash_at_least MAJOR MINOR
  local want_major="$1" want_minor="$2"
  local major minor
  major="$(bash_major)"
  minor="$(bash_minor)"

  (( major > want_major )) && return 0
  (( major < want_major )) && return 1
  (( minor >= want_minor ))
}

# Capability flags (strings: true|false)
cap_mapfile=false
cap_assoc_arrays=false

detect_caps() {
  cap_mapfile=false
  cap_assoc_arrays=false

  # Deterministic version gating (easy to test on one machine).
  if bash_at_least 4 0; then
    cap_mapfile=true
    cap_assoc_arrays=true
  fi
}

print_caps() {
  printf 'cap_mapfile=%s\n' "$cap_mapfile"
  printf 'cap_assoc_arrays=%s\n' "$cap_assoc_arrays"
}
