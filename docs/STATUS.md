# Status

## Timeline (2026-12-18, CST)

- 22:13 disc staged from the user's archive (a 7z archive named `.zip`):
  `G8WE01` "Battalion Wars" (USA), NKit ISO 992,692,224 bytes, 3,323 files.
  `main.dol` SHA-256 `aa98adcb…ce56`. No REL modules.
- The Power Rangers: Dino Thunder host, scripts, launcher and tests copied
  and renamed (`bw-gc`, `BW_*`, `scripts/bwdisc.py`), with that host's
  per-core lock (`69f0acf`). `lift/dgx.json` is still Dino Thunder's and is
  derived for this game next.
- Function boundaries: dtk 1.9.1 `dol split` stopped on an overlap at
  `0x80138820` (a tail jump into `0x80145958`, seeded from the lifter's own
  discovery); with that seed its relocation pass asked for 103 GB at once and
  was stopped by a memory cap. The boundaries come instead from the lifter's
  discovery (`recomp discover --symbols-out`, 13,748 functions).
- SDK names by code signature (`sig_name.py`) against Dino Thunder,
  Falsebound Kingdom, Harvest Moon and Super Mario Sunshine: 552 named
  (420 by signature, 74 by call graph, 58 by anchored similarity).
- Direct GX profile (`lift/dgx.json`, `dgx_game.py`): GXBegin `80163548`
  (header store `801635F4`, vertex count in r30), `__GXData` at `r13-13176`,
  GX library `8015F8FC..8016777C`, proven word for word against Dino
  Thunder's (2003 SDK) although this disc's SDK is April-May 2004.
- The first lift stopped on a reachable zero word at `801447C0`: the word
  after `func_80144244`'s return, called by `bl` from `80145914`
  (`li r3,1; bl`, an exit-style path beside `PPCHalt`). The linker stripped
  that callee; on a GameCube the word raises an illegal-instruction
  exception. The profile now names it as a known stop
  (`"known_stops": ["801447C0:00000000"]`): the lift checks the word, ends
  that path there and emits a trap, and stays strict everywhere else. The
  option comes from `lift/kit07-known-stops.patch`, applied by
  `scripts/patch_kit.sh` to a private copy of the pinned kit (the original
  is never modified), as the OutRun 2006 port does.
