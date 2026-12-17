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
smokeproof -O document.pdf               # keep this version: after r, Tab compares it with the new one
sptool inspect check document.pdf        # print checks: page boxes, fonts, images, colors
sptool -L en info document.pdf           # in English, whatever the environment
```

What is written is in Japanese in a Japanese environment and in English
otherwise; `-L ja` and `-L en` choose.

In the viewer:

| Key | What it does |
|---|---|
| `F1` | Help: all the keys |
| `B` | Outline the page boxes, and name them with their sizes in a panel |
| `D` | Inspection panel: what is drawn at a point, fonts, print checks, the structure |
| `a`, or a click on an annotation | Panel of annotations |
| `P` | The page at its actual size, as large as on paper |
| `s` | Settings of the interface: dark or light, the fonts, the size of the text |
| `r` | Reload the document, after the file has changed; the page shown stays |
| `Tab` | With the option `-O`: the version opened first and the present one in turn, to see what has changed |
| `Esc` | Back to the window alone: close the panels and the page boxes |

The panels do not cover the page: the window grows to make room for them,
the page stays as it is, and a panel scrolls where the screen has no room.
On macOS the search field and the other text fields take Japanese from the
input method, and a trackpad scrolls as the wheel of a mouse does.

The interface is dark, with light text. `s` changes that, and the fonts and
the size of the text; what is chosen is kept in `~/.smokeproof.settings`.

To see what a new version of a document has changed, start the viewer with
`-O`. The version that is opened is kept; after the file has been written again
and reloaded with `r`, `Tab` shows the old version and the new one in turn at
the same place, so that what has changed is seen to move. A panel on the right
says which of the two is shown. The old version stays the one the viewer was
started with. `SMOKEPROOF_COMPARE=1` in the environment does the same as `-O`.

The page last shown of every document is kept in `~/.smokeproof.history`
(up to 0.3.10 in `~/.mupdf.history`, the file of MuPDF's viewer, which is read
as long as the new file is not there, and not written to).

The man pages use the same names: `man smokeproof`, `man sptool`, `man sptool-draw`.

The library and headers are not linked into the Homebrew prefix. They are in
`$(brew --prefix smokeproof)/libexec`. The README and the list of changes are in
`$(brew --prefix smokeproof)/share/doc/smokeproof`.

## Where the options and the keys are described

The table above is a selection. All of them are in these places:

| What | Where |
|---|---|
| All the keys of the viewer | `F1` in the viewer |
| The options of the viewer | `smokeproof -h`, or `man smokeproof` |
| The commands of `sptool` and their options | `sptool` without arguments, `sptool` *command* without arguments, `man sptool` |
| The keys, the mouse, the panels, the settings of the interface and the environment variables, explained | "The viewer" in the [README of SmokeProof](https://github.com/yuw/smokeproof#the-viewer) |
| `sptool`, with examples | "sptool at a glance" in the [same README](https://github.com/yuw/smokeproof#sptool-at-a-glance) |
| What changed in each version | `CHANGES.SmokeProof`, in `$(brew --prefix smokeproof)/share/doc/smokeproof` and in the repository |

The README is installed too, in English and in Japanese, in
`$(brew --prefix smokeproof)/share/doc/smokeproof`.

## Details

See the [SmokeProof repository](https://github.com/yuw/smokeproof).
