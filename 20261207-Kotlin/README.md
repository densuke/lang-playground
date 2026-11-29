# Kotlin を試す (2026-12-07)

「古今東西 プログラミング言語紹介」2026-12-07 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh bash -c 'cd /work && kotlinc hello.kt -include-runtime -d /tmp/h.jar && java -jar /tmp/h.jar'
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

- JDK: Eclipse Temurin 25 の公式イメージ `eclipse-temurin:25-jdk-noble` を、マニフェストの digest で固定
- Kotlin: 2.4.21。JetBrains 公式配布の `kotlin-compiler-2.4.21.zip` (Apache 2.0) を、ビルド時に sha256 を検証して展開
- 動かして確かめたのは linux/arm64 だけです。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.kt` | Hello, World。`kotlinc hello.kt -include-runtime -d h.jar` → `java -jar h.jar` |
| `demo/nullsafe.kt` | null を許す型 `String?` と `?.` `?:`。null を渡しても 0 が返る |
| `demo/shapes.kt` | sealed interface と data class と when。`copy` で一部だけ変えた値 |

## 動かした出力 (2026-11-29)

```
info: kotlinc-jvm 2.4.21 (JRE 25.0.5.1+2-LTS)
Hello, World!
6
0
円 半径 3
長方形 4 x 5
Rect(width=4, height=6)
-rw-r--r-- 1 root root 5679202 Nov 29 01:21 /tmp/h.jar
```

kotlinc の 1 回のコンパイルには数秒かかります。
