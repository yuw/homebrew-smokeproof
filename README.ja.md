# homebrew-smokeproof

[SmokeProof](https://github.com/yuw/smokeproof)のHomebrew tapです．
SmokeProofはMuPDFから派生したPDFビューアーとコマンドラインツールです．

## インストール

```sh
brew tap yuw/smokeproof
brew trust yuw/smokeproof
brew install yuw/smokeproof/smokeproof
```

## アップデート

```sh
brew update
brew upgrade smokeproof
```

## コマンド

Homebrewのmupdfと並べて入れられるよう，MuPDFとは別の名前でインストールします．

| コマンド | 説明 |
|---|---|
| `smokeproof` | PDFビューアー（`smokeproof-gl`の別名） |
| `smokeproof-gl` | PDFビューアー（MuPDFの`mupdf-gl`） |
| `sptool` | コマンドラインツール（MuPDFの`mutool`） |

manページも`man smokeproof`，`man sptool`，`man sptool-draw`のように同じ名前で引けます．

ライブラリとヘッダーはHomebrewのprefixへリンクしません．
`$(brew --prefix smokeproof)/libexec`にあります．

## 詳細

詳しくは[SmokeProofリポジトリ](https://github.com/yuw/smokeproof)を参照してください．
