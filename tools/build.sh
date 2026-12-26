#!/usr/bin/env bash
# Build the Chinese game files from game/GENPEI into a clean folder.
#
#   tools/build.sh OUT     e.g. build/tbh/GENPEI; whatever is in OUT is replaced
set -euo pipefail

out=${1:?usage: tools/build.sh OUT}
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
game=$root/game/GENPEI
tr=$root/translation

mkdir -p "$out"
out=$(cd "$out" && pwd)
case $out in "$root/build/"*) ;; *) echo "OUT must be under build/" >&2; exit 1 ;; esac
command rm -rf "$out"
mkdir -p "$out"
cp "$game"/* "$out/"
python3 "$root/tools/unpack_exe.py" "$game/Main.exe" "$out/Main.exe"
python3 "$root/tools/patch.py" --apply "$tr/main.tsv" "$tr/main_data.tsv" --target "$out/Main.exe"
python3 "$root/tools/patch.py" --apply "$tr/sndata.tsv" --target "$out/Sndata.gp"
python3 "$root/tools/patch.py" --apply "$tr/open.tsv" --target "$out/Open.exe"
python3 "$root/tools/patch.py" --apply "$tr/end.tsv" --target "$out/End.exe"
python3 "$root/tools/message.py" apply "$game/Message.gp" "$tr/message.tsv" "$out/Message.gp"
python3 "$root/tools/textimg.py" "$out"
