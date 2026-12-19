#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# Make a private, patched copy of the pinned Nimbus Lifter Kit 07 under $WORK/kit (the original is never modified),
# as the OutRun 2006 port does for its kit patch.
#
#   scripts/patch_kit.sh KIT_DIR     prints the patched copy's path
#
# lift/kit07-known-stops.patch adds the profile option "known_stops": exact guest words where the console itself
# stops ("ADDR:WORD" in hex). This game's exit path calls a callee the linker stripped to a zero word
# (801447C0, reached by `bl` from 80145914 next to PPCHalt); on a GameCube that word raises an illegal-instruction
# exception. The lift checks the word, ends the walk there and emits a trap at it; every other reachable unknown
# word still fails the lift, and a listed stop the walk never reaches fails it too.
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${BW_WORK:-$(dirname "$REPO_ROOT")/work}"
SRC="${1:?usage: patch_kit.sh KIT_DIR}"
KIT="$WORK/kit"
PATCH="$REPO_ROOT/lift/kit07-known-stops.patch"
STAMP="$(sha256sum "$PATCH" | cut -d' ' -f1) $(git -C "$SRC" rev-parse HEAD)"
if [ -f "$KIT/.patched" ] && [ "$(cat "$KIT/.patched")" = "$STAMP" ]; then echo "$KIT"; exit 0; fi
rm -rf "$KIT"
mkdir -p "$WORK"
cp -a "$SRC" "$KIT"
(cd "$KIT" && patch -p1 -s < "$PATCH")
# the kit's own checksum list names the patched files with their new digests, so `nimbus-lift --verify` still
# checks every file of the copy
for f in $(grep '^+++ b/' "$PATCH" | sed 's|^+++ b/||'); do
  h=$(sha256sum "$KIT/$f" | cut -d' ' -f1)
  grep -v "  $f\$" "$KIT/SHA256SUMS" > "$KIT/SHA256SUMS.new"
  printf '%s  %s\n' "$h" "$f" >> "$KIT/SHA256SUMS.new"
  mv "$KIT/SHA256SUMS.new" "$KIT/SHA256SUMS"
done
"$KIT/nimbus-lift" --verify >/dev/null
printf '%s' "$STAMP" > "$KIT/.patched"
echo "$KIT"
