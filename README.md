# homebrew-smokeproof

Homebrew tap for [SmokeProof](https://github.com/yuw/smokeproof), a PDF viewer and
command-line tools forked from MuPDF.

## Install

```sh
brew tap yuw/smokeproof
brew trust yuw/smokeproof
brew install yuw/smokeproof/smokeproof
```

## Update

```sh
brew update
brew upgrade smokeproof
```

## Commands

SmokeProof is installed under its own command names, so that it can live next to
Homebrew's mupdf.

| Command | Description |
|---|---|
| `smokeproof` | PDF viewer (alias of `smokeproof-gl`) |
| `smokeproof-gl` | PDF viewer (MuPDF's `mupdf-gl`) |
| `sptool` | Command-line tool (MuPDF's `mutool`) |

The man pages use the same names: `man smokeproof`, `man sptool`, `man sptool-draw`.

The library and headers are not linked into the Homebrew prefix. They are in
`$(brew --prefix smokeproof)/libexec`.

## Details

See the [SmokeProof repository](https://github.com/yuw/smokeproof).
