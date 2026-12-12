# SQL を試す (2026-12-21)

「古今東西 プログラミング言語紹介」2026-12-21 回の実験環境です。処理系は SQLite です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh sqlite3 :memory:                 # SQLite のシェルで対話する
./run.sh sqlite3 :memory: ".read /work/hello.sql"
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

Debian 13 (trixie) の apt が配る `sqlite3` パッケージ (3.46.1) を使います。SQLite の最新版ではありません。
ベースイメージ `debian:trixie-slim` はマニフェストの digest で固定していますが、apt のパッケージ版は
Debian の更新で変わることがあります。動かして確かめたのは linux/arm64 の 3.46.1 だけです。

SQL には標準がありますが、処理系ごとに方言があります。ここで動くことは、ほかのデータベースで
そのまま動くことを意味しません。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.sql` | Hello, World。`SELECT` で文字列を返す |
| `demo/fib.sql` | 再帰の共通表式 (`WITH RECURSIVE`) でフィボナッチ数を 10 番目まで出す |
| `demo/emp.sql` | 社員の表を作って 5 行入れる (1 行は給与が NULL) |
| `demo/avg.sql` | 部署ごとの平均と最大 (`WHERE` → `GROUP BY` → `HAVING`) |
| `demo/null.sql` | `NULL = NULL` の結果、`count(*)` と `count(列)` の違い、`IS NULL` |

## 動かした出力 (2026-12-12)

```
3.46.1 2024-08-13 ...
Hello, World!
n=0..10 に対して fib = 0 1 1 2 3 5 8 13 21 34 55
dept=lab avg=550.0 max=600           (avg.sql。sales は平均 425 で落ちる、hr は salary が NULL で落ちる)
equal=NULL is_null=1 / count(*)=5 count(salary)=4 / Eri   (null.sql)
```
