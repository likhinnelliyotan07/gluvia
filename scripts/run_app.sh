#!/usr/bin/env bash
# Runs an app by key: ./scripts/run_app.sh patient|doctor|coach
set -euo pipefail

key="${1:?usage: run_app.sh patient|doctor|coach}"
case "$key" in
  patient) melos run app:patient ;;
  doctor)  melos run app:doctor ;;
  coach)   melos run app:coach ;;
  *) echo "unknown app key: $key" >&2; exit 1 ;;
esac
