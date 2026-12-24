# Provenance

## Game input (not in this repository)

- Battalion Wars, GameCube `G8WE01`, SHA-256 of `main.dol`: `aa98adcb0eb7528eda38bde668a649cf1a652aa608fafe8e847c6a055387ce56`

`build.py` checks the game ID and `main.dol` before it uses a disc.

## Finished programs, version 0.1.1

| System | File | SHA-256 |
| :--- | :--- | :--- |
| Linux x86-64 | `battalion-wars-g8we01-linux-x86_64.run` | `5646a33f6e3f8589a43e922f51315126627a3f84dc3b6108b6bae8530744d5a6` |
| Windows x64 | `battalion-wars-g8we01-windows-x86_64.exe` | `7cc2d17adee1e6b7d0c6d854afcb9830207cfaf5534e0226584946f1fd47a6ea` |
| Android arm64 | `battalion-wars-g8we01-android-arm64.apk` | `cfe9172144f31d05aa481b8ee2d0d632d4ef709d719afe0b59bc7c89377cd46c` |

These record how the programs were made. They don't say how far the game has been played.

## Parts fetched when building

| Part | Source | Revision |
| :--- | :--- | :--- |
| Host | https://github.com/thebabyhippo303/Kami-No-Shinden | `5edcd97a8040bb4d02544514998df20b15785244` |
| Renderer | https://github.com/thebabyhippo303/eye-of-providence | `v0.1.21` |
| Lifter | https://github.com/thebabyhippo303/Nimbus-Lifter | `3afce85e80091062fe991789825548c9d95c1408` |
| SDL 3.4.10 | https://github.com/libsdl-org/SDL | `12b34280415ec8418c864408b93d008a20a6530687ee613d60bfbd20411f2785` (archive SHA-256) |

## Third-party files in this repository

| File | What it is | License |
| :--- | :--- | :--- |
| `launcher/src/stb_truetype.h` | Font drawing, by Sean Barrett | MIT or Unlicense |
| `launcher/src/tnrp_fonts.inc` | The Lato font, by Łukasz Dziedzic | OFL-1.1 |
| `launcher/import/src/launcher/vendor/zstd` | zstd, for compressed discs and the program's own package, by Meta Platforms, Inc. and affiliates | BSD-3-Clause |
| `launcher/import/src/launcher/vendor/lzma` | LZMA SDK, for 7z archives and compressed discs, by Igor Pavlov | LZMA-SDK-9.22 |
| `launcher/import/src/launcher/vendor/bzip2` | bzip2, for compressed discs, by Julian R Seward | bzip2-1.0.6 |
| `launcher/import/src/third_party/unrar` | UnRAR 7.3.2, opens RAR archives. It may not be used to make a RAR archiver, by Alexander Roshal | LicenseRef-UnRAR |

The icons are drawn by a program from the game's name and code. They contain no game art.
