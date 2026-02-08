.PHONY: test lint

test:
	@bash tests/run.sh

lint:
	@command -v shellcheck >/dev/null 2>&1 || { echo "shellcheck not installed; skipping"; exit 0; }
	@shellcheck smart-commit.sh lib/*.sh tests/*.sh
