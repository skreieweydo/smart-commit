#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

"${SCRIPT_DIR}/sprint0_cli.sh"
"${SCRIPT_DIR}/sprint0_caps.sh"

printf 'ALL TESTS: OK\n'
