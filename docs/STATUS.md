# Status

## Timeline (2026-12-18, CST)

- 22:13 disc staged from the user's archive (a 7z archive named `.zip`):
  `G8WE01` "Battalion Wars" (USA), NKit ISO 992,692,224 bytes, 3,323 files.
  `main.dol` SHA-256 `aa98adcb…ce56`. No REL modules.
- The Power Rangers: Dino Thunder host, scripts, launcher and tests copied
  and renamed (`bw-gc`, `BW_*`, `scripts/bwdisc.py`), with that host's
  per-core lock (`69f0acf`). `lift/dgx.json` is still Dino Thunder's and is
  derived for this game next.
- Function boundaries found (13,748 functions) and the SDK named by code
  signature against the earlier GameCube ports (552 named). dtk 1.9.1's
  `dol split` was not used: on this executable its relocation pass asked
  for 103 GB at once and was stopped by a memory cap.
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
- First boot stopped loudly after 8 fields: "incomplete Direct GX draw at a
  command boundary". The game records display lists while it runs (the
  SDK's GXBeginDisplayList at `8020F248`, GXEndDisplayList at `8020F314`,
  linked apart from the rest of the GX library): it turns the CP link off
  (CP_CTRL bit 4), points the CPU FIFO at a buffer and writes a draw of 36
  vertices with one 8-bit index per attribute. The host had no recording
  path, so it took the writes for a live draw. Now, as on the console:
  while the link is off, the core's gather-pipe stores reach the host and go into guest RAM at the PI FIFO write pointer
  in 32-byte bursts; the PI FIFO is kept apart from the CP's, so
  GXEndDisplayList reads the list's true size; playback is the renderer's
  typed display-list call. `BW_TRACE_DL` prints each link change.
- 23:10 first picture: the health and safety screen, 60 FPS.
- 71 s in, the sound microcode stopped the run loudly: 0x1F00 bytes, fnv
  `7708bdfa41638a48`, AX library of Apr 5 2004. Accepted by that
  fingerprint only. Its parameter blocks, dumped (`BW_TRACE_AXPB`), are
  0xF4 bytes like Dino Thunder's: next / current pointers at +0, the ITD
  buffer at +0x38, the update data at +0x4E, so the frame's offsets hold
  (it reads nothing past +0xBA). Not yet checked: a playing voice's format,
  loop and pitch fields (every dumped voice was idle).
- The health and safety screen, the Kuju logo, the memory card prompt (an
  empty card: "create new file" written to `saves/G8WE01-A.raw`), and the
  title screen "PRESS START", at 60 FPS.
- 23:12-23:25 the first mission, Combat Patrol, played live with the
  keyboard: the opening scene in 3D at 60 FPS, then in control at the
  game's 30 FPS in the training camp: the jump over the obstacles, the
  target range cleared with lock-on fire (L to lock, A to fire; "Nice
  shooting, Commander!"), a combat roll. The game's controls screen: L lock,
  stick move, D-pad change view, R free aim, Z transfer, Y order, X wait /
  follow, A fire, B jump / roll, C-stick select unit. Not reached yet: the
  patrol's enemies (the next waypoint sits behind the camp's fences).
- The performance overlay is on by default for `scripts/run.sh` starts too.
- 23:36 first fight: on the patrol, past the trenches, the two Tundran
  listening posts destroyed with lock-on fire.

## Save states (2026-12-18 23:45 to 2026-12-19 00:02, CST)

- F5 / F7 and the F1 menu's Save / Load, `--load-state FILE`. A state is
  about 42 MB.
- First test, on the health and safety screen: saved, moved on to the
  Nintendo logo, loaded; the screen came back and the game went on from it
  (the prompt, then the logo again), 60 FPS.
- 3D test, in Combat Patrol's opening scene: saved with the general on his
  box, ran on to his fall and the next shot, loaded; the same scene came
  back drawn correctly and played on (the fall again).
- After a load the memory card check still passes ("Load successful").
- 00:25 the draw-done ordering fix found in Bionicle Heroes (a draw-done raised
  beside a pending token waits for the token's acknowledgement) is in this host
  too; boots to the title as before. States are version 2 now (the held
  draw-done is part of them); a version 1 state is refused with that reason.
- 2026-12-19 02:35 Eye of Providence 0.1.5 (tag commit `2da1430`, the CPU-written XFB) pinned in `scripts/build_eop.sh`. This game's boot checked on the published 0.1.5 library off screen: no flashed frame.
- 2026-12-19 02:35 Lifter pin: the public Nimbus Lifter `70c9e2c` (known_stops is in it), replacing Kit 07 `c88fc71` plus this port's patch (`lift/kit07-known-stops.patch`, `scripts/patch_kit.sh`, both removed). Proven on Finding Nemo: relifted on the desktop with the unpatched `70c9e2c`, the core is byte-identical (`842b102c...`).
- 2026-12-19 08:35 Eye of Providence 0.1.6 (tag commit `d5b8fdf`: a texture copy sampled through a larger texture descriptor sits at its top-left, which puts Budokai's projected shadows back under the fighters) pinned in `scripts/build_eop.sh`. This game was not re-run on 0.1.6.
