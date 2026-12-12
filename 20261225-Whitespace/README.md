# Whitespace を試す (2026-12-12)

「古今東西 プログラミング言語紹介」2026-12-25 回 (esolang 枠) の実験環境です。

## 使い方

```bash
./run.sh                        # 対話シェル (bash) に入る (wspace が使える)
./run.sh wspace hi.ws           # Hi と出す
./run.sh bash -s < demo.sh      # 全部を順に実行する (実測 1 秒ほど、終了コード 0)
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
初回だけビルドします (Internet Archive から作者の配布物を取り、GHC でビルドします。数分かかります)。`demo/` が `/work` に入ります。

## 見えないソースを扱う注意 (最初に読む)

Whitespace のソースは **空白・タブ・改行だけ**です。エディタ・整形ツール・git の設定が、行末の空白を削ったり、タブを空白に変えたりすると、
プログラムが別物になります (**エラーが出ずに、何も出さずに正常終了する**こともあります。下の「つまずき」1)。

- `demo/*.ws` は `demo/make-demo.sh` が `printf` と `tr` で作ります。エディタで直さないでください
- 作り直したら、`cd demo && shasum -a 256 -c ws.sha256` (Linux は `sha256sum -c ws.sha256`) で、元のバイト列のままか確かめられます
- 中身を見るには `cat -A hi.ws` (`^I` がタブ、`$` が改行)、または `od -c hi.ws`
- このフォルダの `.gitattributes` は `*.ws -text -diff` です (改行コード変換をせず、差分も中身を出さずバイト数だけにします)

## 処理系について

- 動かしているのは、**作者 Edwin Brady と Chris Morris が公開した公式の処理系 (Haskell 製、wspace)** です。
  公式サイト (Durham 大学 CompSoc、http://compsoc.dur.ac.uk/whitespace/) の配布物で、いまは元のサイトに繋がらないため、
  **Internet Archive が保存した tarball** を、ビルドのときに取得して sha256 を検証します。
  - `wspace` … 0.3 (tarball の日付は 2004-05-04。公式サイトの最新版。stack の `copy` / `slide` 命令が加わった)
    `https://web.archive.org/web/20100212214517id_/http://compsoc.dur.ac.uk/whitespace/downloads/wspace-0.3.tgz`
    sha256 `53e47bf05df991c1d0f88a75cf5208bfc42d42b87f8fe3e8ee6a05ac78544a73`
  - `wspace-02` … 0.2 (2003 年の版。tarball の日付は 2003-03-31。公式サイトの Released April 1st, 2003 と同じ時期)
    `https://web.archive.org/web/20031206072906id_/http://compsoc.dur.ac.uk/whitespace/wspace.tgz`
    sha256 `5c8de0f6c783b0280d12f999f4435338a8dbc1ea226ea6478060e17c1929c142`
- ソースは GPL v2 以降 (配布物の `COPYING`)。リポジトリには同梱せず、イメージの中の `/opt/wspace-0.3` と `/opt/wspace-0.2` に置きます。
  作者の例題と、実行できるチュートリアル (`docs/tutorial.html`) もそこにあります。
- 公式の配布物は 2003〜2004 年の GHC 5.02 向けです。今の GHC (Debian trixie の 9.6.6) では、**import の名前 2 か所 (`IO` → `System.IO`、`System` → `System.Environment`) だけ**
  直してビルドします (Dockerfile の `sed`)。ほかは原本のままです。コンパイルの警告は出ます。
- **0.3 の tarball の起動表示は、中身が 0.3 でも `wspace 0.2 (c) 2003 Edwin Brady` のままです** (`main.hs` の文字列が更新されていない)。
  どちらの版か見分けるには、コマンド名 (`wspace` が 0.3、`wspace-02` が 0.2) を見てください。
- ベースは `debian:trixie-slim` (マニフェスト digest で固定)。linux/arm64 で確認しています。Debian trixie の apt には Whitespace の処理系が見当たりません (`apt-cache search` で確認。2026-12-12)。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hi.ws` | `Hi` と改行を出す 45 バイト。コメントなし。画面には何も見えない |
| `demo/hi_commented.ws` | 同じプログラムに、命令の合間へコメント (空白なしの英字) を書いたもの |
| `demo/hi_oops.ws` | コメントに空白を 1 つ入れてしまった失敗例 |
| `demo/hi_noend.ws` | 終わりの命令 `LLL` を忘れた失敗例 |
| `demo/hi_copy.ws` | 0.3 で加わった `copy` を使う (`aba` と出る) |
| `demo/make-demo.sh` | 上の `.ws` を作り直す (`printf` と `tr`) |
| `demo/ws.sha256` | 上の `.ws` のハッシュ |

作者の例題 (`hworld.ws` `count.ws` `fact.ws` `calc.ws` `name.ws` `hanoi.ws`) は、イメージの中の `/opt/wspace-0.3/examples/` にあります。
**0.2 の tarball に入っている `fact.ws` は、5 を入れると 24 を出します (階乗が 1 つずれる)。** 0.3 の `examples/fact.ws` と、公式サイトに置かれていた `fact.ws` は 120 を出します。

## 命令の早見 (作者のチュートリアルより。S=空白、T=タブ、L=改行)

| 命令を決める頭 (IMP) | 意味 | 例 |
|---|---|---|
| `S` | スタック操作 | `SS` + 数 = 数を積む、`LS` = 複製、`LT` = 入れ替え、`LL` = 捨てる |
| `TS` | 算術 | `SS` = 足す、`ST` = 引く、`SL` = 掛ける、`TS` = 割る、`TT` = 余り |
| `TT` | ヒープ | `S` = 書く、`T` = 読む |
| `L` | 制御 | `SS` ラベル、`ST` 呼ぶ、`SL` 飛ぶ、`TS` 0 なら飛ぶ、`TT` 負なら飛ぶ、`TL` 戻る、`LL` 終わり |
| `TL` | 入出力 | `SS` 文字を出す、`ST` 数を出す、`TS` 文字を読む、`TT` 数を読む |

数は「符号 (S=正、T=負)、2 進数 (S=0、T=1)、L」。プログラムは `LLL` で終わります。

## 動かした出力 (2026-12-12、linux/arm64、`./run.sh bash -s < demo.sh`)

```
### 1. 見えないプログラム (45 バイト。画面には何も見えない)
   	  	   
	
     		 	  	
	
     	 	 
	
  


45 hi.ws
### 2. 見えるようにする (^I はタブ、$ は改行)
   ^I  ^I   $
^I$
     ^I^I ^I  ^I$
^I$
     ^I ^I $
^I$
  $
$
$
### 3. 動かす
Hi
終了コード=0
### 4. 空白・タブ・改行以外は無視される (コメントを書ける)
push_72_h:   ^I  ^I   $
out:^I$
  push_105_i:   ^I^I ^I  ^I$
out:^I$
  push_10_newline:   ^I ^I $
out:^I$
  end:$
$
$
空白だけ取り出すと hi.ws と同じ
Hi
終了コード=0
### 5. 説明書の HTML が、そのままプログラム (作者の [Fact|Tut]orial)
Enter a number: 5! = 120
終了コード=0
### 6. ループと再帰: ハノイの塔 (作者の例題、3 枚)
Enter a number: 1 -> 3
1 -> 2
3 -> 2
1 -> 3
2 -> 1
2 -> 3
1 -> 3
終了コード=0
### 7. つまずき 1: 行末の空白を削る整形をかけると、何も出さずに正常終了する
終了コード=0
### 8. つまずき 2: タブを空白に変えると、命令として読めない
wspace: Unrecognised input
終了コード=1
### 9. つまずき 3: コメントに空白を書くと、その空白が命令になる (0.3 では黙って別の結果になる)
   ^I  ^I   $
print it:^I$
H
終了コード=0
wspace-02: Unrecognised input
終了コード=1
### 10. つまずき 4: 終わりの命令 (LLL) を忘れる
Hi
wspace: Prelude.!!: index too large
終了コード=1
### 11. 0.3 で加わった命令 copy。0.3 の wspace は動かし、0.2 の wspace-02 は読めない
aba
終了コード=0
wspace-02: Unrecognised input
終了コード=1
```

## つまずき

1. **行末の空白を削る整形ツールを通すと、何も出さずに正常終了する** (`sed 's/[ \t]*$//'` で再現。終了コード 0)。エディタの「保存時に末尾の空白を削る」設定でも起きる
2. **タブを空白へ変換すると、命令として読めない** (`Unrecognised input`、終了コード 1)
3. **コメントの空白は命令になる。** 0.3 では別の命令 (stack の `slide`) と読まれ、`Hi` が `H` になるだけで、エラーも出ない。0.2 では `Unrecognised input` で止まる
4. 終わりの命令 `LLL` を忘れると、最後まで実行したあと `Prelude.!!: index too large` で止まる (終了コード 1)
5. 改行コード CRLF は、この処理系では問題なく動く (CR は「空白・タブ・改行以外」として無視される。`demo.sh` には入れていない。2026-12-12 に `sed 's/$/\r/'` で確認)
