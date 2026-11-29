# Scala を試す (2026-12-09)

「古今東西 プログラミング言語紹介」2026-12-09 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh scala run /work/hello.scala      # 1 本だけ動かす
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

公式イメージ `eclipse-temurin:25-jdk-noble` (JDK 25、Ubuntu 24.04) を、マニフェストの digest で固定して使います。
その上に Scala 3.10.1 (2026-11-11 リリース。Apache-2.0) の公式配布 (GitHub Releases の tar.gz) を、sha256 を確かめて入れています。
`scala` コマンドは配布物に入っている実行器 (Scala CLI 1.18.0) です。初回起動で依存を取りに行かないよう、イメージのビルド時に一度コンパイルして温めてあります。
動かして確かめたのは linux/arm64 の 3.10.1 だけです。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.scala` | Hello, World。`scala run hello.scala` |
| `demo/expr.scala` | enum で式のデータ型を作り、パターンマッチで計算する |
| `demo/expr_missing.scala` | expr.scala から場合分けを 1 つ消したもの。コンパイラが書き忘れを警告する (実行はできる) |
| `demo/words.scala` | コレクションの関数で単語を数える |
| `demo/interop.scala` | Java の `LocalDate` をそのまま使う |

## 動かした出力 (2026-11-29)

```
Scala code runner version: 1.18.0
Scala version (default): 3.10.1
Hello, World!
Mul(Add(Num(1),Num(2)),Num(4)) = 12
warn: match may not be exhaustive. It would fail on pattern case: Expr.Mul(_, _)
2026-12-09 は WEDNESDAY
```
