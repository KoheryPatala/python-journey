#!/usr/bin/env bash
# Lint everything, then run the week's tests.
set -euo pipefail
cd "$(dirname "$0")"

.venv/bin/ruff check .
.venv/bin/pytest "$@"
