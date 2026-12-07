#!/usr/bin/env bash
# Regenerate po/messages.pot from src/ and merge it into po/ja.po.
# Requires: mdbook 0.5.x, mdbook-i18n-helpers, gettext (msgmerge).
set -euo pipefail
cd "$(dirname "$0")/.."

MDBOOK_OUTPUT='{"xgettext": {"pot-file": "messages.pot"}}' mdbook build -d po
msgmerge --update --backup=none --no-fuzzy-matching po/ja.po po/messages.pot
msgfmt --statistics -o /dev/null po/ja.po
