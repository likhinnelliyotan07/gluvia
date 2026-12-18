#!/usr/bin/env bash
# Installs workspace dependencies and generates localization classes.
set -euo pipefail

if ! command -v melos >/dev/null 2>&1; then
  echo "Installing melos…"
  dart pub global activate melos
fi

melos bootstrap
melos run gen:l10n
echo "Bootstrap complete."
