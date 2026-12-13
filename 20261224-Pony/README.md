# Pony を試す (2026-12-24)

「古今東西 プログラミング言語紹介」2026-12-24 回の実験環境です。

## 使い方

```bash
./run.sh                                          # 対話シェル (sh) に入る
./run.sh sh -c 'cd /work && ponyc -V0 -o /tmp hello && /tmp/hello'   # 1 本だけ動かす
./run.sh sh -s < demo.sh                          # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。イメージは Alpine Linux なので、シェルは bash ではなく sh です。

## 処理系について

公式イメージ `ghcr.io/ponylang/ponyc:0.78.2` (ponyc 0.78.2、2026-11-12 リリース) を、
マニフェストの digest で固定して使います。arm64 / amd64 の両方が配られています。
動かして確かめたのは linux/arm64 の 0.78.2 だけです。イメージは約 520 MB あります。

Docker Hub の `ponylang/ponyc` は 2023 年 12 月で更新が止まっており、amd64 だけなので使いません。
Pony のコンパイラには、`ponyc` にディレクトリ (パッケージ) を渡します。ファイル 1 本を直接は渡しません。

## 入っているもの

| ディレクトリ | 内容 |
|---|---|
| `demo/hello/` | Hello, World。`actor Main` の `new create` が入口 |
| `demo/fib/` | 型を書く再帰関数。`fib(10)` で 55 |
| `demo/share/` | `iso` のデータを別のアクターへ渡す。コンパイルが通って `n = 1` |
| `demo/race/` | `ref` のデータを別のアクターへ渡す。コンパイルエラー |
| `demo/leak/` | `consume` で渡したあとの変数を使う。コンパイルエラー |
| `demo/frozen/` | `val` のデータを書き換える。コンパイルエラー |

## 動かした出力 (2026-12-12)

```
0.78.2-c7a0a04 [release]
Hello, World!
55
n = 1
Error:
/work/leak/main.pony:13:5: can't use a consumed local or field in an expression
    c.n = 99
    ^
Error:
/work/race/main.pony:5:11: this parameter must be sendable (iso, val or tag)
  be work(c: Counter ref, out: OutStream) =>
          ^
Error:
/work/frozen/main.pony:7:9: left side is immutable
    c.n = 1
        ^
-rwxr-xr-x    1 root     root        446672 ... /tmp/hello   (この環境の値)
```

エラーの文面は ponyc の版で変わることがあります。
