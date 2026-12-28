#!/usr/bin/env bash
# Runs the checks this repo needs before a change is done: the same list the main CI job runs.
# Used by CI and by the Claude Code Stop hook. Runs every check, lists what failed, exits 1 on failure.
# Assumes dependencies are installed (npm ci / pip install -e ".[dev]").
cd "$(dirname "$0")/.." || exit 1
failed=()
run() { echo "==> $*"; "$@" || failed+=("$*"); }

run env CI=true npm test -- --watchAll=false
run npm run test:server
run env CI=true npm run build

if [ ${#failed[@]} -gt 0 ]; then
  echo "Failed checks:"
  printf "  - %s\n" "${failed[@]}"
  exit 1
fi
echo "All checks passed."
