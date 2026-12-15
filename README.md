# homebrew-smokeproof

Homebrew tap for [SmokeProof](https://github.com/yuw/smokeproof), a PDF viewer
and a command-line tool forked from MuPDF, for looking inside a PDF: page
boxes, fonts, drawing commands, print checks. It speaks English and Japanese.

[SmokeProof](https://github.com/yuw/smokeproof)のHomebrew tapです．日本語の説明は
[README.ja.md](README.ja.md)にあります．

The formula builds on macOS.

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

## Coming from BiPDF

SmokeProof was called BiPDF up to version 0.2.7, and this tap was
`yuw/bipdf`. To move to the new name, take the old one out first:

```sh
brew uninstall bipdf
brew untap yuw/bipdf
brew tap yuw/smokeproof
brew install yuw/smokeproof/smokeproof
```

The commands `bipdf`, `bipdf-gl` and `bitool` are now `smokeproof`,
`smokeproof-gl` and `sptool`, and the environment variables that began with
`BIPDF_` begin with `SMOKEPROOF_`.

## Commands

SmokeProof is installed under its own command names, so that it can live next to
Homebrew's mupdf.

| Command | Description |
|---|---|
| `smokeproof` | PDF viewer (alias of `smokeproof-gl`) |
| `smokeproof-gl` | PDF viewer (MuPDF's `mupdf-gl`) |
| `sptool` | Command-line tool (MuPDF's `mutool`) |

```sh
smokeproof document.pdf                  # open the viewer; F1 shows the keys
smokeproof -b all -P document.pdf        # with the page boxes outlined, at actual size
sptool inspect check document.pdf        # print checks: page boxes, fonts, images, colors
sptool -L en info document.pdf           # in English, whatever the environment
```

What is written is in Japanese in a Japanese environment and in English
otherwise; `-L ja` and `-L en` choose.

The man pages use the same names: `man smokeproof`, `man sptool`, `man sptool-draw`.

The library and headers are not linked into the Homebrew prefix. They are in
`$(brew --prefix smokeproof)/libexec`. The README and the list of changes are in
`$(brew --prefix smokeproof)/share/doc/smokeproof`.

## Details

See the [SmokeProof repository](https://github.com/yuw/smokeproof).
