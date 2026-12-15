# homebrew-bipdf

Homebrew tap for [BiPDF](https://github.com/yuw/bipdf), a PDF viewer and
command-line tools forked from MuPDF.

## Install

```sh
brew tap yuw/bipdf
brew trust yuw/bipdf
brew install yuw/bipdf/bipdf
```

## Update

```sh
brew update
brew upgrade bipdf
```

## Commands

BiPDF is installed under its own command names, so that it can live next to
Homebrew's mupdf.

| Command | Description |
|---|---|
| `bipdf` | PDF viewer (alias of `bipdf-gl`) |
| `bipdf-gl` | PDF viewer (MuPDF's `mupdf-gl`) |
| `bitool` | Command-line tool (MuPDF's `mutool`) |

The man pages use the same names: `man bipdf`, `man bitool`, `man bitool-draw`.

The library and headers are not linked into the Homebrew prefix. They are in
`$(brew --prefix bipdf)/libexec`.

## Details

See the [BiPDF repository](https://github.com/yuw/bipdf).
