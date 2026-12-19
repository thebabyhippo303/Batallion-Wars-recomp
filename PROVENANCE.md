# Provenance

Everything in this repository is GPL-3.0-only unless a file says otherwise.

## Started from

- **Power Rangers: Dino Thunder GameCube port** (same owner, GPL-3.0-only)
  at `69f0acf`: the host (`host/`), scripts, launcher, tests and build files,
  renamed (`bw-gc`, `BW_*` switches) and adapted to this game (disc ID,
  `main.dol` digest). Its own provenance carries over with the files: it
  started from the Yu-Gi-Oh! The Falsebound Kingdom port
  (https://github.com/thebabyhippo303/Yu-Gi-Oh-The-Falsebound-Kingdom-Timed-Bring-Up
  at `c73687c`), which started from the Harvest Moon: A Wonderful Life port,
  which started from the
  Super Mario Sunshine port, which started from the Beyblade VForce port
  (Hashi components under MIT in `third_party/hashi`, the DejaVu font for the
  IPL ROM font).
- Not used: any decompilation of this game.

- **Lifter:** the public Nimbus Lifter at commit `70c9e2c` (pinned in
  `scripts/make_core.sh`). It has the `known_stops` profile option inside it;
  until 2026-12-19 this port carried that option as a patch to a private copy
  of Kit 07 (`c88fc71`).
