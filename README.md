# lang-playground

YouTube「古今東西 プログラミング言語紹介」で取り上げた言語を、手元で試すための環境集です。

動画を見て「ちょっと触ってみたい」と思ったときに、処理系の入れ方で消耗しないように
用意しています。1 コマンドで処理系のシェルに入れることを基準にしています。

## ブラウザだけで試す (インストール不要)

このリポジトリの **Code → Codespaces → Create codespace on main** で、ブラウザ上に環境が
立ち上がります。Docker も入った状態なので、そのまま動かせます。

```bash
cd 20260922-Standard_ML
./run.sh
```

手元に何も入れずに試せます。Codespaces は個人アカウントでも毎月の無料枠があります。

## 手元で試す

```bash
git clone https://github.com/densuke/lang-playground.git
cd lang-playground/20260924-Oberon
./run.sh
```

`run.sh` は `container` (macOS 26 の Apple container) / `docker` / `podman` のうち、
見つかったものを使います。初回はイメージを作るので数分かかります。2 回目以降はキャッシュが
効くので数秒です。

> **Apple container を使う場合の注意。** `run.sh` は毎回 `container build` を呼びます。
> オプションなしの `container build` は、ビルド用の builder を既定の割り当て
> (2 CPU / 2GB) で作り直すことがあり、そのときはビルドのキャッシュも消えます。
> 処理系をソースからビルドする環境 (Datalog など) では、2GB ではビルドが長引いたり
> 止まったりします。その場合は割り当てを増やしてイメージを作り、`run.sh` を通さずに
> 直接起動してください (`run.sh` を使うと builder がまた既定値で作り直されます)。
>
> ```bash
> container build -c 6 -m 12G -t lang-datalog 20261126-Datalog
> container run --rm -it -v "$PWD/20261126-Datalog/demo:/work" lang-datalog
> ```

直接コマンドを流すこともできます。

```bash
./run.sh sh -c 'voc -m Hello.Mod && ./Hello'
```

## 収録している言語

<!-- langs:start (scripts/update_readme.py が生成) -->
| 公開日 | 言語 | ディレクトリ |
|---|---|---|
| 2026-07-14 | Prolog | [20260714-Prolog](20260714-Prolog) |
| 2026-08-13 | Pascal | [20260813-Pascal](20260813-Pascal) |
| 2026-08-17 | Self | [20260817-Self](20260817-Self) |
| 2026-08-18 | Logo | [20260818-Logo](20260818-Logo) |
| 2026-08-19 | Eiffel | [20260819-Eiffel](20260819-Eiffel) |
| 2026-08-20 | Scheme | [20260820-Scheme](20260820-Scheme) |
| 2026-08-21 | Fractran | [20260821-Fractran](20260821-Fractran) |
| 2026-08-24 | Ada | [20260824-Ada](20260824-Ada) |
| 2026-08-25 | Inform 7 | [20260825-Inform7](20260825-Inform7) |
| 2026-08-26 | Smalltalk | [20260826-Smalltalk](20260826-Smalltalk) |
| 2026-08-28 | Unlambda | [20260828-Unlambda](20260828-Unlambda) |
| 2026-08-31 | MUMPS | [20260831-MUMPS](20260831-MUMPS) |
| 2026-09-01 | SETL | [20260901-SETL](20260901-SETL) |
| 2026-09-02 | PostScript | [20260902-PostScript](20260902-PostScript) |
| 2026-09-03 | Miranda | [20260903-Miranda](20260903-Miranda) |
| 2026-09-04 | 文言 | [20260904-Wenyan](20260904-Wenyan) |
| 2026-09-07 | B | [20260907-B](20260907-B) |
| 2026-09-08 | CLU | [20260908-CLU](20260908-CLU) |
| 2026-09-09 | occam | [20260909-occam](20260909-occam) |
| 2026-09-10 | REXX | [20260910-REXX](20260910-REXX) |
| 2026-09-11 | Malbolge | [20260911-Malbolge](20260911-Malbolge) |
| 2026-09-14 | C | [20260914-C](20260914-C) |
| 2026-09-15 | Haskell | [20260915-Haskell](20260915-Haskell) |
| 2026-09-16 | Python | [20260916-Python](20260916-Python) |
| 2026-09-17 | D | [20260917-D](20260917-D) |
| 2026-09-18 | Subleq | [20260918-Subleq](20260918-Subleq) |
| 2026-09-21 | PL/I | [20260921-PL_I](20260921-PL_I) |
| 2026-09-22 | COBOL | [20260922-COBOL](20260922-COBOL) |
| 2026-09-22 | Standard ML | [20260922-Standard_ML](20260922-Standard_ML) |
| 2026-09-23 | Tcl | [20260923-Tcl](20260923-Tcl) |
| 2026-09-24 | Oberon | [20260924-Oberon](20260924-Oberon) |
| 2026-09-25 | Thue | [20260925-Thue](20260925-Thue) |
| 2026-09-28 | Lua | [20260928-Lua](20260928-Lua) |
| 2026-09-29 | Racket | [20260929-Racket](20260929-Racket) |
| 2026-09-30 | Julia | [20260930-Julia](20260930-Julia) |
| 2026-10-01 | Nim | [20261001-Nim](20261001-Nim) |
| 2026-10-02 | Grass | [20261002-Grass](20261002-Grass) |
| 2026-10-05 | LISP | [20261005-LISP](20261005-LISP) |
| 2026-10-06 | Koka | [20261006-Koka](20261006-Koka) |
| 2026-10-07 | BASIC | [20261007-BASIC](20261007-BASIC) |
| 2026-10-08 | Lustre | [20261008-Lustre](20261008-Lustre) |
| 2026-10-09 | ArnoldC | [20261009-ArnoldC](20261009-ArnoldC) |
| 2026-10-12 | C++ | [20261012-CPP](20261012-CPP) |
| 2026-10-13 | Unison | [20261013-Unison](20261013-Unison) |
| 2026-10-14 | Perl | [20261014-Perl](20261014-Perl) |
| 2026-10-15 | Elixir | [20261015-Elixir](20261015-Elixir) |
| 2026-10-16 | Hexagony | [20261016-Hexagony](20261016-Hexagony) |
| 2026-10-19 | Java | [20261019-Java](20261019-Java) |
| 2026-10-20 | JOSS | [20261020-JOSS](20261020-JOSS) |
| 2026-10-21 | R | [20261021-R](20261021-R) |
| 2026-10-22 | Idris 2 | [20261022-Idris](20261022-Idris) |
| 2026-10-23 | Iota | [20261023-Iota](20261023-Iota) |
| 2026-10-26 | Mercury | [20261026-Mercury](20261026-Mercury) |
| 2026-10-27 | Linda | [20261027-Linda](20261027-Linda) |
| 2026-10-28 | Ruby | [20261028-Ruby](20261028-Ruby) |
| 2026-10-29 | Egison | [20261029-Egison](20261029-Egison) |
| 2026-10-30 | Whenever | [20261030-Whenever](20261030-Whenever) |
| 2026-11-02 | JavaScript | [20261102-JavaScript](20261102-JavaScript) |
| 2026-11-03 | ALGOL | [20261103-ALGOL](20261103-ALGOL) |
| 2026-11-04 | PowerShell | [20261104-PowerShell](20261104-PowerShell) |
| 2026-11-05 | Alloy | [20261105-Alloy](20261105-Alloy) |
| 2026-11-06 | Binary Lambda Calculus | [20261106-BLC](20261106-BLC) |
| 2026-11-09 | TypeScript | [20261109-TypeScript](20261109-TypeScript) |
| 2026-11-10 | Erlang | [20261110-Erlang](20261110-Erlang) |
| 2026-11-11 | C# | [20261111-CSharp](20261111-CSharp) |
| 2026-11-12 | Rocq (Coq) | [20261112-Coq](20261112-Coq) |
| 2026-11-13 | Bitwise Cyclic Tag (BCT) | [20261113-Cyclic_Tag](20261113-Cyclic_Tag) |
| 2026-11-16 | Rust | [20261116-Rust](20261116-Rust) |
| 2026-11-17 | Simula | [20261117-Simula](20261117-Simula) |
| 2026-11-18 | Bash | [20261118-Bash](20261118-Bash) |
| 2026-11-19 | Forth | [20261119-Forth](20261119-Forth) |
| 2026-11-20 | Lazy K | [20261120-Lazy_K](20261120-Lazy_K) |
| 2026-11-23 | FORTRAN | [20261123-FORTRAN](20261123-FORTRAN) |
| 2026-11-24 | Icon | [20261124-Icon](20261124-Icon) |
| 2026-11-25 | Swift | [20261125-Swift](20261125-Swift) |
| 2026-11-26 | Datalog (Soufflé) | [20261126-Datalog](20261126-Datalog) |
| 2026-11-27 | INTERCAL | [20261127-INTERCAL](20261127-INTERCAL) |
| 2026-11-30 | Go | [20261130-Go](20261130-Go) |
| 2026-12-01 | Clean | [20261201-Clean](20261201-Clean) |
| 2026-12-02 | PHP | [20261202-PHP](20261202-PHP) |
| 2026-12-03 | Zig | [20261203-Zig](20261203-Zig) |
| 2026-12-04 | Brainfuck | [20261204-Brainfuck](20261204-Brainfuck) |
| 2026-12-07 | Kotlin | [20261207-Kotlin](20261207-Kotlin) |
| 2026-12-08 | Modula-2 | [20261208-Modula-2](20261208-Modula-2) |
| 2026-12-09 | Scala | [20261209-Scala](20261209-Scala) |
| 2026-12-10 | Oz | [20261210-Oz](20261210-Oz) |
| 2026-12-11 | FALSE | [20261211-FALSE](20261211-FALSE) |
| 2026-12-14 | OCaml | [20261214-OCaml](20261214-OCaml) |
| 2026-12-15 | SNOBOL | [20261215-SNOBOL](20261215-SNOBOL) |
| 2026-12-16 | Lean | [20261216-Lean](20261216-Lean) |
| 2026-12-17 | BCPL | [20261217-BCPL](20261217-BCPL) |
| 2026-12-18 | Befunge | [20261218-Befunge](20261218-Befunge) |
| 2026-12-21 | SQL | [20261221-SQL](20261221-SQL) |
| 2026-12-22 | APL | [20261222-APL](20261222-APL) |
| 2026-12-23 | Common Lisp | [20261223-CommonLisp](20261223-CommonLisp) |
| 2026-12-24 | Pony | [20261224-Pony](20261224-Pony) |
| 2026-12-25 | Whitespace | [20261225-Whitespace](20261225-Whitespace) |
| 2026-12-28 | Visual Basic (VB.NET) | [20261228-Visual_Basic](20261228-Visual_Basic) |
| 2026-12-29 | Hope | [20261229-Hope](20261229-Hope) |
| 2026-12-30 | MATLAB (GNU Octave) | [20261230-MATLAB](20261230-MATLAB) |
| 2026-12-31 | sed | [20261231-sed](20261231-sed) |
<!-- langs:end -->

## ディレクトリの中身

| ファイル | 内容 |
|---|---|
| `Dockerfile` | 処理系を入れた環境の定義 |
| `run.sh` | 環境に入るためのスクリプト |
| `demo.sh` | 動画で流したコマンドを順に実行する (`./run.sh bash -s < demo.sh`) |
| `README.md` | その言語の説明、実行結果、つまずきやすい点 |
| `demo/` | 動画に出てきたコード |

`demo/` の中身は**動画で見せたコードと同じもの**です。書き写す必要はありません。

## 動画用に端末を収録するとき (制作側の memo)

`asciinema` で録る。**サイズ指定は `--window-size`**。`--cols` / `--rows` というオプションは
無く、指定しても黙って無視されて 80x24 で録れてしまう。

```bash
asciinema rec --overwrite --idle-time-limit 2 --window-size 68x16 \
    -c <収録スクリプト> out.cast
```

**`./run.sh bash -s < demo.sh` は収録では動かない。** 上の表に書いてある対話用の
書き方で、`run.sh` は stdout が端末のときだけ `-t` を付けるため、stdin がファイル
リダイレクトだと container が失敗して **cast が 1 秒足らずで終わる**。収録では stdin を
使わない形にする。

```bash
./run.sh bash -c "$(cat <中で流すスクリプト>)"
```

**コンテナの起動は 1 回にまとめる。** `run.sh` をコマンドごとに呼ぶと、6 段階の起動
スピナーが毎回映り込む。

## 動作環境

`linux/arm64` を既定にしています。Apple Silicon の Mac と ARM の Linux でそのまま動きます。
amd64 でも動きますが、処理系によってはビルドに時間がかかります。

## ライセンス

`demo/` のコードと各ディレクトリの `Dockerfile` / `run.sh` は自由に使ってください。
各言語の処理系そのもののライセンスは、それぞれの配布元を参照してください。
