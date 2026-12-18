#!/usr/bin/env bash
# Unified monorepo runner for Gluvia.
# Usage: ./scripts/monorepo.sh [setup|all|get|l10n|format|format-check|analyze|test|web|clean]
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

CMD="${1:-all}"

run_setup() {
  echo "==> Checking Flutter & Dart..."
  flutter --version
  if ! command -v melos >/dev/null 2>&1; then
    echo "==> Installing melos..."
    dart pub global activate melos
  fi
  echo "==> Setting up .env files from .env.example..."
  for app_dir in apps/*; do
    if [ -f "$app_dir/.env.example" ] && [ ! -f "$app_dir/.env" ]; then
      cp "$app_dir/.env.example" "$app_dir/.env"
      echo "  -> Created $app_dir/.env"
    fi
  done
  run_pub_get
  run_l10n
  echo "Setup complete."
}

run_pub_get() {
  echo "==> Running flutter pub get across workspace..."
  flutter pub get
}

run_l10n() {
  echo "==> Generating localizations for all apps..."
  for app_dir in apps/*; do
    if [ -f "$app_dir/l10n.yaml" ]; then
      echo "  -> $app_dir"
      (cd "$app_dir" && flutter gen-l10n)
    fi
  done
}

run_format() {
  echo "==> Formatting all Dart files..."
  dart format apps packages
}

run_format_check() {
  echo "==> Checking Dart formatting..."
  dart format --output=none --set-exit-if-changed apps packages
}

run_analyze() {
  echo "==> Running static analysis (--fatal-infos)..."
  dart analyze --fatal-infos .
}

run_test() {
  echo "==> Running tests across all packages and apps..."
  while IFS= read -r -d '' pubspec; do
    pkg_dir="$(dirname "$pubspec")"
    if [ -d "$pkg_dir/test" ]; then
      echo "  -> Testing $pkg_dir"
      (cd "$pkg_dir" && flutter test)
    fi
  done < <(find apps packages -name "pubspec.yaml" -print0 | sort -z)
}

run_web_builds() {
  echo "==> Building release web bundles for all apps..."
  for app in patientapp doctorapp coachapp; do
    echo "  -> Building $app (web)"
    (cd "apps/$app" && flutter build web --release)
  done
}

run_clean() {
  echo "==> Cleaning all packages and apps..."
  while IFS= read -r -d '' pubspec; do
    pkg_dir="$(dirname "$pubspec")"
    echo "  -> Cleaning $pkg_dir"
    (cd "$pkg_dir" && flutter clean)
  done < <(find apps packages -name "pubspec.yaml" -print0 | sort -z)
  run_pub_get
}

case "$CMD" in
  setup)
    run_setup
    ;;
  all)
    run_pub_get
    run_l10n
    run_format
    run_analyze
    run_test
    echo "All monorepo tasks completed successfully."
    ;;
  get)
    run_pub_get
    ;;
  l10n)
    run_l10n
    ;;
  format)
    run_format
    ;;
  format-check)
    run_format_check
    ;;
  analyze)
    run_analyze
    ;;
  test)
    run_test
    ;;
  web)
    run_pub_get
    run_l10n
    run_web_builds
    ;;
  clean)
    run_clean
    ;;
  *)
    echo "Usage: $0 [setup|all|get|l10n|format|format-check|analyze|test|web|clean]" >&2
    exit 1
    ;;
esac
