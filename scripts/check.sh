#!/usr/bin/env bash
# CI-style verification: formatting, analysis and tests.
set -euo pipefail

melos run format:check
melos run analyze
melos run test
echo "All checks passed."
