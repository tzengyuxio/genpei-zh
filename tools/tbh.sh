#!/usr/bin/env bash
# Build the players' patcher with tbh-patcher (recipe: tbh/genpei-zh.json).
#
#   tools/tbh.sh          build the game files, pack build/genpei-zh.tbh, check it
#   tools/tbh.sh apps     the same, then the four patchers into build/
#
# Needs game/GENPEI, uv and ../tbh-patcher (or TBH_PATCHER); `apps` also needs
# what tbh-patcher's app/README.md lists.
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
patcher=${TBH_PATCHER:-$root/../tbh-patcher}
tbh() { (cd "$patcher" && uv run python -I -m tbh "$@"); }

"$root/tools/build.sh" "$root/build/tbh/GENPEI" >/dev/null
tbh pack "$root/tbh/genpei-zh.json" -o "$root/build/genpei-zh.tbh"
tbh check "$root/build/genpei-zh.tbh" genpei "$root/game/GENPEI"

if [ "${1:-}" = apps ]; then
  for platform in windows macos; do
    tbh app "$root/build/genpei-zh.tbh" --platform "$platform"
    tbh app "$root/build/genpei-zh.tbh" --platform "$platform" --lite
  done
fi
