#!/usr/bin/env bash

set -Eeuo pipefail
IFS=$'\n\t'

VERSION="0.0.0-sprint0"

# Resolve project root relative to this script, even if invoked via symlink.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# shellcheck source=lib/compat.sh
. "${SCRIPT_DIR}/lib/compat.sh"
# shellcheck source=lib/ui.sh
. "${SCRIPT_DIR}/lib/ui.sh"

main() {
  if ! is_bash; then
    die 3 "This script requires Bash. Run with: bash smart-commit.sh"
  fi

  detect_caps

  local arg
  while (($#)); do
    arg="$1"
    case "$arg" in
      --help|-h)
        usage
        exit 0
        ;;
      --version)
        printf '%s\n' "$VERSION"
        exit 0
        ;;
      --debug-caps)
        # intentionally undocumented: used by tests
        print_caps
        exit 0
        ;;
      *)
        die 2 "Unknown option: $arg"
        ;;
    esac
  done

  # Sprint 0: no functional behavior yet.
  usage
  exit 2
}

main "$@"
