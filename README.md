# Battalion Wars · GameCube to Linux

A native static-recompilation port of **Battalion Wars**
(GameCube, USA, `G8WE01`) built with the TNRP method: the game's PowerPC
code is lifted ahead of time to C (**Nimbus Lifter Kit 07**) and compiled to
a native module, and a host supplies guest RAM, the Flipper device
registers, timing and interrupts, pads, memory card, disc and the audio
DSP's work. Graphics go only through **Eye of Providence (EoP)**, the TNRP
Vulkan renderer. There is no emulator and no interpreter, and no fallback
path: an unlifted guest address, an unknown device register or an
unrecognised DSP command is a loud stop that names itself.

A timed bring-up, built live on stream. `docs/STATUS.md` has the exact state.

## No game code or assets are in this repository

You need your own disc of the USA release (`G8WE01`). Everything made from
the disc is written to `../work` next to this checkout and never committed.

## Save states

In the game window, **F5** saves a state and **F7** loads the newest one; the
in-game F1 menu's Save and Load do the same. States are files in
`../work/states` (`--state-dir DIR` puts them elsewhere), and
`--load-state FILE` starts the game from one.

A state is taken between two runs of the lifted code, so it holds the whole
machine: CPU registers, main RAM, ARAM, every device the host models, the
Direct GX gather state, and the GX register file the renderer was last
handed. A load resets the renderer's stream and hands it every register
again. The memory card is never part of a state: loading one never takes
your saves back. A state belongs to one lift of the game; a state made with
another core is refused with the reason.
