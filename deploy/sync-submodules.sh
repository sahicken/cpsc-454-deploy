#!/usr/bin/env bash
# Pull the latest main of our backend/frontend repos into the deploy pins.
# Usage: deploy/sync-submodules.sh [--commit]
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git submodule update --init
git submodule update --remote backend frontend
git submodule status backend frontend
if [ "${1:-}" = "--commit" ]; then
  git add backend frontend
  git diff --cached --quiet || git commit -m "chore: bump backend/frontend submodule pins"
fi
