# homebrew-smokeproof

[SmokeProof](https://github.com/yuw/smokeproof)のHomebrew tapです．
SmokeProofは，MuPDFから派生したPDFビューアー（macOSのアプリケーションでもあります）と
コマンドラインツールです．組版したPDFの校正のためのもので，ページボックス，文字1つずつの枠，
新旧の版の切り替え，フォント，描画命令，印刷用のチェックを調べる機能を持ちます．表示と出力は
日本語と英語に対応します．

An English version is in [README.md](README.md).

formulaはmacOSでビルドします．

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

## BiPDFからの移行

SmokeProofは，バージョン0.2.7まではBiPDFという名前で，このtapも`yuw/bipdf`でした．
新しい名前へ移るには，先に古いほうを外します．

```sh
brew uninstall bipdf
brew untap yuw/bipdf
brew tap yuw/smokeproof
brew install yuw/smokeproof/smokeproof
```

コマンド`bipdf`，`bipdf-gl`，`bitool`は，`smokeproof`，`smokeproof-gl`，`sptool`になりました．
`BIPDF_`で始まっていた環境変数は，`SMOKEPROOF_`で始まります．

## コマンド

Homebrewのmupdfと並べて入れられるよう，MuPDFとは別の名前でインストールします．

| コマンド | 説明 |
|---|---|
| `smokeproof` | PDFビューアー（`smokeproof-gl`の別名） |
| `smokeproof-gl` | PDFビューアー（MuPDFの`mupdf-gl`） |
| `sptool` | コマンドラインツール（MuPDFの`mutool`） |
| `SmokeProof.app` | ビューアーのmacOSアプリケーション（下記） |

```sh
smokeproof document.pdf                  # ビューアーを開く．F1でキーの一覧
smokeproof -b all -P document.pdf        # ページボックスを線で表示し，原寸で開く
smokeproof -O document.pdf               # 新旧の比較のパネルを出して開く．rのあと，Tabで新旧を見比べる
sptool inspect check document.pdf        # 印刷用のチェック：ページボックス，フォント，画像，色
sptool -L en info document.pdf           # 環境にかかわらず英語で出力する
```

表示と出力は，日本語の環境では日本語，それ以外では英語になります．`-L ja`と`-L en`で選べます．

ビューアーでは，次のキーが使えます．

| キー | 動作 |
|---|---|
| `F1` | ヘルプ（すべてのキーの一覧） |
| `B` | ページボックスを線で表示し，名前と大きさをパネルに示す |
| `X` | 文字と図版の枠を表示する．ページと枠，枠だけ，なしの順（`K`：ボディー，インク境界，両方．`V`：図形の枠も） |
| `d` | 見開きで表示する（開いた本と同じ2ページ．`M`：奇数ページを右に置くか，左に置くか） |
| `D` | 解析パネル（クリックした位置に描かれているもの，フォント，印刷用のチェック，文書の構造） |
| `a`，または注釈のクリック | 注釈のパネル |
| `P` | ページを原寸（紙の上と同じ大きさ）で表示する |
| `s` | 表示の設定（ダークとライト，書体，文字の大きさ） |
| `r` | 文書を読み込み直す（ファイルが更新されたあとに使う）．表示中のページはそのまま．読み込み直すまでは，PDFファイルが書き換えられても前の内容のまま読め，ウィンドウのタイトルに更新の旨が出てタイトルバーが青くなる |
| `/`，`n`，`N` | 検索，次の一致，前の一致．最後のページを過ぎると先頭のページから続ける |
| `Tab` | 更新されたファイルを`r`で読み込み直したあと：最初に開いた版と今の版を交互に表示し，変わった箇所を確かめる |
| `O` | 新旧の比較のパネルを出す／しまう |
| `Esc` | ウィンドウだけの状態に戻る（パネルとページボックスの表示を閉じる） |

パネルはページを覆いません．パネルの分だけウィンドウが広がり，ページの表示は変わりません．
画面に余地がないときは，パネルをスクロールできます．macOSでは，検索欄などの入力欄に，
入力メソッドで日本語を入力できます．また，マウスのホイールと同じように，トラックパッドでも
スクロールできます．

UIは，暗い背景に明るい文字です．`s`キーで，配色，書体，文字の大きさを変えられます．選んだ内容は
`~/.smokeproof.settings`に保存されます．

文書の新しい版で変わった箇所を確かめるのに，オプションは要りません（0.3.15までは`-O`が
必要でした）．ファイルが書き直されたあと`r`で読み込み直すと，`Tab`で，最初に開いた版と新しい版が
同じ位置で交互に表示されます．すばやく切り替えると，変わった箇所が動いて見えます．
どちらを表示しているかは，最初の`Tab`で右側に出るパネルが示します．パネルは`O`で出し入れでき，
`-O`を付けると最初から出ます．おおもとの版は，起動したときに開いた版のままです．そのためにビューアーは，
開いたときのファイルの写しを，終了するまで`~/.cache/smokeproof`に置きます．APFSではクローンに
なり，ファイルが書き直されるまではディスクを使いません．

`d`で，開いた本と同じように2ページを並べて表示します．偶数ページとその次の奇数ページが
1つの見開きになり，1ページ目は単独で自分の側に置かれます．奇数ページは右に置きます（左綴じの本）．
`M`で奇数ページを左に置き（右綴じの本），どちらにしたかは次の起動でも覚えています．もう一方の
ページをクリックすると，そちらがパネルや選択の対象になります．

文字の並び方を見るには，`X`で文字1つずつと図版の枠をページに重ねます．もう一度押すと枠だけに
なります．文字の枠は，`K`でボディー（既定），インク境界，両方を切り替えます．ボディーの幅と位置は
ファイルが持つ字幅と字送りそのもので，高さは1em（文字サイズ）です．接しているボディーは線を共有し，
字間が空いていれば線が2本になります．`V`で図形（パス）の枠も出せます．右のパネルが，線の色の
意味と数を示します．

### アプリケーション

ビューアーは，アイコンとメニューバーの付いたmacOSのアプリケーションとしても入ります．場所は
`$(brew --prefix smokeproof)/SmokeProof.app`です．「アプリケーション」フォルダーに並べるには，
次のようにします．

```sh
ln -sfn "$(brew --prefix smokeproof)/SmokeProof.app" /Applications/SmokeProof.app
```

これで，Finderの「このアプリケーションで開く」，アイコンへのドロップ，
`open -a SmokeProof document.pdf`で書類を開けます．メニューの「ファイル」→「最近使った書類」に，
最近開いた書類が並びます．書類を見るのも新旧を比べるのも，同じひとつのアプリケーションです．
書類はそれぞれ別のビューアーが表示するので，2つ目の書類を開くと別のプロセスが起動し，Dockには
書類の数だけアイコンが並びます．PDFの既定のアプリケーションにはなりません．手許でビルドした
ものなので，署名はなく，要りもしません．

文書ごとの最後に表示していたページは，`~/.smokeproof.history`に保存されます（0.3.10までは
MuPDFのビューアーと同じ`~/.mupdf.history`でした．新しいファイルがまだないあいだはそちらを
読み，書き込みはしません）．

manページも`man smokeproof`，`man sptool`，`man sptool-draw`のように同じ名前で引けます．

ライブラリとヘッダーはHomebrewのprefixへリンクしません．
`$(brew --prefix smokeproof)/libexec`にあります．READMEと変更点の一覧は
`$(brew --prefix smokeproof)/share/doc/smokeproof`にあります．

## オプションとキー操作の詳しい説明がある場所

上の表は抜粋です．すべてのオプションとキー操作は，次の場所で確かめられます．

| 知りたいこと | 見る場所 |
|---|---|
| ビューアーのすべてのキー | ビューアーで`F1` |
| ビューアーのオプション | `smokeproof -h`，または`man smokeproof` |
| `sptool`のコマンドとそのオプション | 引数なしの`sptool`，引数なしの`sptool` *コマンド*，`man sptool` |
| キー，マウス，パネル，表示の設定，環境変数の説明 | [SmokeProofのREADME](https://github.com/yuw/smokeproof/blob/master/README.ja.md)の「ビューアー」 |
| `sptool`の使い方と例 | 同じREADMEの「sptoolの早見」 |
| 版ごとの変更点 | `CHANGES.SmokeProof`（`$(brew --prefix smokeproof)/share/doc/smokeproof`とリポジトリにある） |

READMEは，英語版と日本語版の両方が`$(brew --prefix smokeproof)/share/doc/smokeproof`にも
インストールされます．

## 詳細

詳しくは[SmokeProofリポジトリ](https://github.com/yuw/smokeproof)を参照してください．
