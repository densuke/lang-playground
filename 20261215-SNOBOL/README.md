# SNOBOL を試す (2026-12-15)

「古今東西 プログラミング言語紹介」2026-12-15 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh snobol4 /work/hello.sno          # 1 本だけ動かす
./run.sh bash -s < demo.sh                # 全部を順に実行する
./run.sh bash -c 'cd /work && snobol4 expr.sno < formulas.txt'
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

Phil Budne の CSNOBOL4 2.3.5 (2026-10-18 リリース。BSD 系ライセンス)。SNOBOL4 の元の実装 (Bell 研のマクロ実装) を C に移したものです。
Debian の apt には無いため、配布の tar.gz (https://ftp.regressive.org/snobol4/snobol4-2.3.5.tar.gz) を、Dockerfile で sha256 を検証してからビルドします。
ベースは `debian:trixie-slim` で、マニフェストの digest で固定しています。arm64 / amd64 の両方が配られています。
動かして確かめたのは linux/arm64 の 2.3.5 だけです。ビルド時の regression tests も通っています。

macOS の Homebrew にも `snobol4` (2.3.5) がありますが、この環境では試していません。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.sno` | Hello, World。1 文と END だけ |
| `demo/fib.sno` | 再帰のフィボナッチ。文が失敗すると次の行へ進む性質を使う |
| `demo/date.sno` | パターンを部品から組み立てて、文章から年月日を取り出す |
| `demo/expr.sno` | 四則演算の文法をパターンで書き、`formulas.txt` の 4 行が式かどうかを判定する |
| `demo/words.sno` | 単語を数える (TABLE と SORT)。`words.txt` を標準入力に渡す |
| `demo/pitfall.sno` | わざと失敗する例。`X = 1+2` は演算子の前後に空白が無いので構文エラーになる |
| `demo/pitfall2.sno` | わざと失敗する例その 2。文を 1 桁目から書くと、ラベルと見なされて構文エラーになる |

## 動かした出力 (2026-12-02)

```
CSNOBOL4B version 2.3.5 (October 18, 2026)
Hello, World!
FIB(10) = 55
year  = 2026
month = 10
day   = 18
2*(3+4)-5   正しい式
(1+2   式ではない
12/(3-1)   正しい式
7+*2   式ではない
```

`pitfall.sno` は `Illegal character in element`、`pitfall2.sno` は `Erroneous subject` と出て、終了コード 1 で止まります。

## 収録 (cast)

`rec-all.sh` が `assets/run.cast` と `assets/feature.cast` を録ります。`retime-cast.py` が、台詞の尺に合わせて各ステップの開始時刻を付け替えます。
