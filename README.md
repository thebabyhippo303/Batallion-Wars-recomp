# Battalion Wars · GameCube to Linux - Windows & Android coming soon

A native static-recompilation port of **Battalion Wars** (GameCube, USA,
`G8WE01`) built with the TNRP method: the game's PowerPC code is lifted
ahead of time to C (**[Nimbus Lifter](https://github.com/thebabyhippo303/Nimbus-Lifter)
commit `70c9e2c`**) and compiled to a native module, and a GPL-3.0 host supplies guest
RAM, the Flipper device registers, timing and interrupts, pads, memory card,
disc and the audio DSP's work. Graphics go only through
**[Eye of Providence](https://github.com/thebabyhippo303/eye-of-providence)
(EoP)**, the TNRP Vulkan renderer, opened as a GX window session. There is no
emulator and no interpreter anywhere in this tree, and no fallback path: an
unlifted guest address, an unknown device register or an unrecognised DSP
command is a loud stop that names itself. You supply your own disc.

[Quick start](#quick-start) · [Launcher](#launcher) · [Controls](#controls) ·
[Save states](#save-states) · [Status](#status) · [Timed development](#timed-development)

## Combat Patrol gameplay

| | |
|---|---|
| ![The title screen: PRESS START over the world map](docs/screenshots/title.png) | ![Combat Patrol's briefing on the map of the Western Frontier and the Tundran Territories](docs/screenshots/briefing.png) |
| ![The opening scene: Tundran tanks lined up at the border fence](docs/screenshots/opening.png) | ![The Tundran leaders on their balcony, one waving a red scarf](docs/screenshots/tundra-balcony.png) |
| ![Brigadier Betty: "Wait a minute! What's this joker doing in Frontier territory? He must be a Tundran SPY! After him!"](docs/screenshots/spy.png) | ![The rifleman at the end of a Tundran trench on the patrol](docs/screenshots/trench.png) |
| ![Locked on a Tundran listening post in the forest, firing](docs/screenshots/listening-post.png) | ![The first listening post blows apart](docs/screenshots/post-destroyed.png) |
| ![Locked on the second listening post, its health bar dropping](docs/screenshots/second-post.png) | ![Save states in a 3D scene: saved with the general on his box, the scene ran on, F7 brought it back](docs/screenshots/save-states.png) |

Captured directly from the Linux port in the EoP window, at 1× (640 × 480),
with the performance overlay on, played live with the keyboard. The fight
pictures are frames from the live feed of the patrol.

**Verified so far** — boot through the health and safety screen, the
Nintendo, Dolby and Kuju logos and the title; an empty memory card gets the
game's file; the main menu, Mission Select and the briefing; Combat Patrol's
opening scene in 3D (60 FPS); in control at the game's own 30 FPS through the
training camp (obstacles, the target range cleared with lock-on fire, a
combat roll); the patrol: Betty's spy alert, the trenches, and both Tundran
listening posts destroyed with lock-on fire. Save states (F5 / F7) in menus
and in a 3D scene. Not verified yet: finishing a mission and the career save
written at its end, loading that save after a restart, a game started with
the launcher's PLAY button (the launcher was checked to show everything
ready; the play above was started with `scripts/run.sh`), a controller,
speaker output (the AX frames are mixed and played, nobody has listened
critically), Windows and Android.

## No game code or assets are in this repository

You need your own disc of the USA release (`G8WE01`): a plain ISO, an NKit
ISO, or the 7z/zip archive it came in. Setup checks the game ID and the
SHA-256 of its `main.dol`. Everything made from the disc (the lifted C, the
compiled core, saves, save states, renderer caches) is written to `../work`
next to this checkout and is never committed (see `.gitignore`).

## Requirements

- Linux x86-64 with a Vulkan driver (the renderer needs `libvulkan.so.1`,
  `libpng16` and `libfreetype`; see EoP's `REQUIREMENTS.txt`).
- Clang 20 (or clang), CMake 3.25+, Ninja, Python 3.12+, git, curl, patch,
  binutils (`nm`).
- For the launcher window: `python3-gi` with GTK 3. For archives: `7z`.
- Memory for the lift: this game has 13,748 functions, and lifting and
  compiling them ran out of memory on a 15 GB laptop, so the core was built
  on a desktop with more. Plan for a machine with at least 32 GB, or a large
  swap.

On Ubuntu:

```sh
sudo apt-get install build-essential git cmake ninja-build clang-20 python3 python3-gi \
  gir1.2-gtk-3.0 p7zip-full curl libvulkan1 libpng16-16t64 libfreetype6
```

## Quick start

```sh
# 1. Once: download Eye of Providence 0.1.6 (checksum pinned), build the host,
#    unpack and check your disc, lift and compile the game (all into ../work).
scripts/setup.sh "/path/to/your/Battalion Wars disc or archive"

# 2. Play: the graphical launcher ...
scripts/launcher.sh
#    ... or straight from the command line
scripts/run.sh

# optional: a "Play Battalion Wars" desktop entry with your disc's banner as icon
scripts/desktop.py
```

| Script | What it does |
|---|---|
| `scripts/setup.sh [DISC]` | Checks the tools, gets Eye of Providence, builds the host, stages your disc and lifts the game |
| `scripts/build_eop.sh` | Downloads the Eye of Providence 0.1.6 release and checks its SHA-256 (`EOP_FROM_SOURCE=1` builds tag v0.1.6 instead) |
| `scripts/build_host.sh` | Builds `build/bw-gc` |
| `scripts/make_core.sh DISC` | Lifts `main.dol` into one native core at `-O2` with the pinned Nimbus Lifter |
| `scripts/run.sh [DISC] [options]` | Plays: checks the disc, builds what is missing, starts `bw-gc` with the core and the renderer |
| `scripts/launcher.sh` | The GTK launcher |
| `scripts/desktop.py` | A desktop entry with the disc's banner |

The lift makes one native core from `main.dol` (this game has no REL
modules), about 200 MB in `../work/ppc`. `EOP_LIB=/path/to/libsagas_live_graphics.so`
uses a renderer library you already have.

### Launcher

![The launcher: disc G8WE01 verified, Eye of Providence 0.1.4 (release), host built, one core lifted; internal resolution, full screen, vertical sync, performance overlay and volume](docs/screenshots/launcher.png)

**Choose disc…** takes an ISO, NKit ISO or an archive (unpacked once into
`../work/disc`); the cover is your disc's own banner. **Set up…** runs
`scripts/setup.sh` with a live log. **PLAY** starts the game with the
settings on the right: internal resolution 1× to 6×, full screen, vertical
sync, the performance overlay (on by default) and volume. These are Eye of
Providence settings: the launcher writes them to the renderer's files in
`../work/eop/user` before each start, and the in-game **F1** menu changes the
same files. **Controls** lists the keys, **Saves folder** opens
`../work/saves`. If the game stops, the launcher shows the last lines of its
log.

## Controls

| Keyboard | GameCube | In Battalion Wars |
|---|---|---|
| Arrow keys | Control stick | Move |
| `X` | A | Fire |
| `Z` | B | Jump / roll |
| `C` / `S` | X / Y | Wait / follow · give an order |
| `D` | Z | Transfer to another unit |
| `Q` / `W` | L / R | Lock on · free aim |
| `I` `J` `K` `L` | C-stick | Select a unit (not yet checked in play) |
| `T` `F` `G` `H` | D-pad | Change view (one press of `T` showed no change; not yet checked further) |
| `Return` | Start | Pause / skip a scene shot |
| `F5` / `F7` | — | Save state / load the newest state |
| `F1` / `F3` / `F11` | — | Renderer menu / performance overlay / full screen |

The first two columns are the port's key table (the launcher's
**Controls**); the third is what the game's own controls screen says. A
controller works as player 1 through the renderer's SDL3 input; bind
buttons in F1 → Controls.

## Save states

**F5** saves a state and **F7** loads the newest one; the F1 menu's Save and
Load do the same. States are files in `../work/states` (`--state-dir DIR`
puts them elsewhere), and `--load-state FILE` starts the game from one.

A state is taken between two runs of the lifted code, so it holds the whole
machine: CPU registers, main RAM, ARAM, every device the host models, the
Direct GX gather state, and the GX register file the renderer was last
handed. A load resets the renderer's stream and hands it every register
again. The memory card is never part of a state: loading one never takes
your saves back. A state belongs to one lift of the game and one state
version (now 2); another is refused with the reason, and the game goes on.

## Status

**The first mission is playable natively**: Combat Patrol's training camp
and patrol, with lock-on fights against the Tundran listening posts, driven
live in the EoP window on Linux; the game's AX audio frames are mixed by the
host; the memory card gets the game's file. `docs/STATUS.md` has the exact
verified list, the stops met and how each was closed.

## Bring-up notes

- **Function boundaries** come from the lifter's own discovery
  (`recomp discover --symbols-out`), and SDK names from signatures matched
  against earlier ports of the same SDK; the GX library was proven word for
  word against Dino Thunder's (`dgx_game.py`, `lift/dgx.json`).
- **A known stop.** The game's exit path calls a callee the linker stripped
  (a zero word at `801447C0`). The lifter stops on such a word by design; the
  lift profile names that one word in `known_stops`, an option of the pinned
  Nimbus Lifter (`70c9e2c`), which checks the word and emits the console's own
  stop there.
- **Display lists recorded at run time.** While the game records a display
  list (`GXBeginDisplayList`), the CP link is off and the gather-pipe bytes
  go into guest RAM at the PI FIFO write pointer in 32-byte bursts, as on the
  console; playback is the renderer's typed display-list call.
- **The AX microcode** of this game's SDK (April 2004) is accepted by its
  fingerprint (0x1F00 bytes, fnv `7708bdfa41638a48`); its parameter blocks
  were checked against the frame's offsets.
- **Draw-done behind a token.** A draw-done raised in the same slice as a
  PE token is now held until the game acknowledges the token (its handler
  writes the status back as it read it, which would clear the draw-done
  unseen). Found in the Bionicle Heroes port; carried here for parity.

## Performance

No route has been measured for this port yet. What the overlay showed while
playing on the laptop (Intel Core Ultra 7 155H, Arc graphics, Linux,
renderer at 1×): 60 FPS in menus and scenes, the game's own 30 FPS in play,
Speed 100%, and Max (headroom) between about 250% and 600%. A recorded route
with uncapped and paced numbers, 1% lows and frame times is still to do.

## Replay and diagnostics

Run options: `--frames N`, `--seconds N`, `--uncapped`, `--status-every N`,
`--trace-{mmio,spr,di,si,dsp,exi} N`, `--save-dir DIR`, `--card-a FILE`,
`--eop-dir DIR`, `--state-dir DIR`, `--load-state FILE`; see
`build/bw-gc --help`. `--frames` and `--seconds` only stop a run; only
`--uncapped` lifts the real-speed pacing.

The pad of channel 1 can be recorded and replayed by video field:
`BW_PAD_RECORD=FILE` writes `FIELD BUTTONS X Y` lines, `BW_PAD_REPLAY=FILE`
plays them back and then hands the pad back to live input. GPU sync is
deterministic, so a recorded route replays exactly; give each replay its own
empty `--save-dir`. Other switches: `BW_TRACE_PAD`, `BW_TRACE_MC`
(memory-card commands), `BW_TRACE_PERF` (the overlay's numbers once a
second), `BW_TRACE_FIN=LO:HI` (GPU sync state per field), `BW_TRACE_DL`
(display-list link changes), `BW_TRACE_IRQ`, `BW_THREADS` (the guest threads
at the stop), `BW_DUMP_RAM=FILE` (guest RAM at a stop), `BW_FRAME_LOG=FILE`
(one line per game picture). `BW_DET_SYNC=0` raises GPU interrupts when the
renderer reports instead of at the emulated point (faster, not exact).

No recorded route ships yet: a replay of the first fight is still to do.

## Smoke test

```sh
tests/smoke.sh ../work/ppc/native/*.so /path/to/disc.iso /path/to/libsagas_live_graphics.so 120
ctest --test-dir build --output-on-failure   # Hashi gc-dev contract test
scripts/gate.sh                               # source rules (EoP required, no FIFO path)
```

## Source layout

| Path | What |
|---|---|
| `host/gc_host.cpp` | The host: DOL/disc loader, Flipper device model (CP/PE/VI/PI/MI/DSP+ARAM+AI/DI/SI/EXI/GP), timing and interrupts, the EoP session (Direct GX records, audio, pads, overlay numbers), memory card, IPL RTC/SRAM/font, save states |
| `host/gc_ax.cpp` | The AX DSP microcode's frame work: command lists, voice decode (ADPCM/PCM), resampling, mixing, AI-DMA output |
| `lift/` | The lift profile (with its known stop) and the Direct GX descriptor |
| `launcher/launcher.py` | The GTK launcher (`--check` prints what is ready without a window) |
| `scripts/` | Setup, play, launcher, desktop entry, renderer, host and core builds, disc check (`bwdisc.py`), source gate |
| `third_party/hashi/` | Vendored Hashi components (GPL-3.0): `gc-dev` (DTK, memory card, SRAM) and `gc-cheats` |
| `docs/STATUS.md` | What is verified, the stops met and how each was closed |

## Timed development

Clock started with the first commit, 2026-12-18 22:17 CST. Times are from
then.

- **T+0** — Start: the Power Rangers: Dino Thunder host and scripts,
  renamed for this game (`bw-gc`, `BW_*`), disc ID and `main.dol` digest.
- **T+13 min** — The Direct GX profile: `GXBegin` proven against Dino
  Thunder's. Lifted on the desktop: 13,748 functions.
- **T+24 min** — The known stop at `801447C0` (a stripped callee) named in
  the profile through the private kit patch.
- **T+50 min** — Display lists recorded at run time go into guest RAM.
- **T+53 min** — The AX microcode (April 2004) accepted by its fingerprint.
  First picture: the health and safety screen, 60 FPS; then the logos, the
  memory card's new file and the title.
- **T+55–68 min** — Combat Patrol played live: the opening scene in 3D, the
  training camp's obstacles, the target range cleared ("Nice shooting,
  Commander!"), a combat roll.
- **T+79 min** — First fight on the patrol: past the trenches, both Tundran
  listening posts destroyed with lock-on fire.
- **T+1 h 44 min** — Save states: F5 / F7, the F1 menu, `--load-state`;
  proven on the health screen and in a 3D scene.
- **T+2 h 06 min** — The draw-done held behind a pending token (from the
  Bionicle Heroes bring-up); states move to version 2.
- **T+2 h 20 min** — The Eye of Providence 0.1.4 release in place of a local
  build; the launcher's lift line corrected (no REL modules); this README in
  the template's structure, with pictures from the live play.

## Changes made to Eye of Providence

None: this port uses the unmodified Eye of Providence **0.1.6** release
(tag commit `d5b8fdf`), which `scripts/build_eop.sh` downloads and checks. 0.1.6's one change, a texture copy sampled through a larger descriptor placed at its top-left, was made for the Budokai shadows; this game was not re-run on 0.1.6.
The play and measurements above were on 0.1.4. 0.1.5's one change, the
CPU-written XFB, was made for the movie ports (Dino Thunder, Finding Nemo,
Cars); this game's boot was checked on 0.1.5 off screen (2,279 frames, no
flashed frame).

## License and provenance

The host, scripts, launcher and documents are **GPL-3.0-only** (`LICENSE`).
The vendored Hashi components are GPL-3.0, as upstream Hashi now is
(`third_party/hashi/LICENSE`). Nimbus Lifter (pinned commit `70c9e2c`),
Eye of Providence (0.1.6 release) and the game disc are not bundled and stay
under their own terms. The host started from the Power Rangers: Dino Thunder
port, whose lineage goes back through Yu-Gi-Oh! The Falsebound Kingdom,
Harvest Moon: A Wonderful Life and Super Mario Sunshine to Beyblade VForce;
no emulator code is used and no decompilation of this game. Exact revisions
and borrowed components are in `PROVENANCE.md`.
