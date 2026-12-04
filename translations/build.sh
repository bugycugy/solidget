#!/usr/bin/env sh
# Compile the Turkish catalog into the Plasma applet package.
set -eu
cd "$(dirname "$0")/.."
msgfmt --check --check-format \
    -o package/contents/locale/tr/LC_MESSAGES/plasma_applet_io.github.solidget.mo \
    translations/tr.po
