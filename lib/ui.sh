#!/usr/bin/env bash

usage() {
  cat <<'USAGE'
Usage:
  smart-commit.sh [--help] [--version]

Sprint 0:
  - CLI scaffold only
  - Capability detection is available via internal --debug-caps (tests)

USAGE
}

err() {
  printf 'error: %s\n' "$*" >&2
}

die() {
  local code="$1"
  shift || true
  err "$*"
  exit "$code"
}

log_debug() {
  # Placeholder for future sprints (gated by --debug).
  # Intentionally no-op for Sprint 0.
  :
}
