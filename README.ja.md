# homebrew-bipdf

[BiPDF](https://github.com/yuw/bipdf)のHomebrew tapです．
BiPDFはMuPDFから派生したPDFビューアーとコマンドラインツールです．

## インストール

```sh
brew tap yuw/bipdf
brew trust yuw/bipdf
brew install yuw/bipdf/bipdf
```

## アップデート

```sh
brew update
brew upgrade bipdf
```

## コマンド

Homebrewのmupdfと並べて入れられるよう，MuPDFとは別の名前でインストールします．

| コマンド | 説明 |
|---|---|
| `bipdf` | PDFビューアー（`bipdf-gl`の別名） |
| `bipdf-gl` | PDFビューアー（MuPDFの`mupdf-gl`） |
| `bitool` | コマンドラインツール（MuPDFの`mutool`） |

manページも`man bipdf`，`man bitool`，`man bitool-draw`のように同じ名前で引けます．

ライブラリとヘッダーはHomebrewのprefixへリンクしません．
`$(brew --prefix bipdf)/libexec`にあります．

## 詳細

詳しくは[BiPDFリポジトリ](https://github.com/yuw/bipdf)を参照してください．
