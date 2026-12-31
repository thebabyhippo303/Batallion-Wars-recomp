# Provenance

## Game input (not in this repository)

- Battalion Wars, GameCube `G8WE01`, SHA-256 of `main.dol`: `aa98adcb0eb7528eda38bde668a649cf1a652aa608fafe8e847c6a055387ce56`

`build.py` checks the game ID and `main.dol` before it uses a disc.

## Finished programs, version 0.1.4

| System | File | SHA-256 |
| :--- | :--- | :--- |
| Linux x86-64 | `battalion-wars-g8we01-linux-x86_64.run` | `dfdaf4bdc9563dab554c9bae609098465a7fac858055df8791fe0375bd66f37b` |
| Windows x64 | `battalion-wars-g8we01-windows-x86_64.exe` | `ebde1560cda4671fb0a02c89b70ae3428ce0ac2d2f3edad599cbea1f4284aadf` |
| Android arm64 | `battalion-wars-g8we01-android-arm64.apk` | `d666ec92cfdf5de5c3449db447c34643c00f06c1f89de90b473a1213c135483d` |

These record how the programs were made. They don't say how far the game has been played.

## Parts fetched when building

| Part | Source | Revision |
| :--- | :--- | :--- |
| Host | https://github.com/thebabyhippo303/Kami-No-Shinden | `6d4b5437bf5b5f779dc0931b54af9e8170af176b` |
| Renderer | https://github.com/thebabyhippo303/eye-of-providence | `v0.1.26` |
| Lifter | https://github.com/thebabyhippo303/Nimbus-Lifter | `66c75eb4c045be1be1324e05ce33ac24fa9ce8c0` |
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
