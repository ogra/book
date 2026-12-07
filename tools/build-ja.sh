#!/usr/bin/env bash
# Build the Japanese edition into book/ja.
set -euo pipefail
cd "$(dirname "$0")/.."
MDBOOK_BOOK__LANGUAGE=ja mdbook build -d book/ja
