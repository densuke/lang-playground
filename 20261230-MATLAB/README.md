# MATLAB (GNU Octave) を試す (2026-12-30)

「古今東西 プログラミング言語紹介」2026-12-30 回の実験環境です。
**MATLAB は商用製品でコンテナでは動かせないため、互換を目指す GNU Octave で動かします。MATLAB そのものではありません。**
(MATLAB は The MathWorks, Inc. の登録商標です。)

## 使い方

```bash
./run.sh                                  # 対話シェル (bash)
./run.sh octave-cli --quiet               # Octave の対話シェル
./run.sh octave-cli --quiet /work/hello.m
```

`container` / `docker` / `podman` のいずれかがあれば動きます。`demo/` が `/work` に入ります。

## 処理系について

Debian 13 (trixie) の apt の `octave` パッケージを使います (版は下の実機の値)。Octave の最新版ではありません。
ベースイメージは digest で固定していますが、apt のパッケージ版は Debian の更新で変わることがあります。
デモは `%` コメント・`disp`・一重引用符など MATLAB と共通の範囲で書きましたが、**MATLAB では動かして確かめていません**。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.m` | Hello, World |
| `demo/fib.m` | for ループでフィボナッチ数を 10 番目まで |
| `demo/solve.m` | 連立方程式を `A \ b` で解く |
| `demo/subscript.m` | 範囲 `10:10:50`・1 始まりの添字・`end`・列優先 |

## 動かした出力

(2026-12-20、GNU Octave 9.4.0 (Debian 13.8 の apt octave 9.4.0-1)、linux/arm64)

```
$ octave-cli --version | head -1
GNU Octave, version 9.4.0
$ octave-cli --quiet hello.m
Hello, World!
$ octave-cli --quiet fib.m
    1    1    2    3    5    8   13   21   34   55
$ octave-cli --quiet solve.m          # x = 0.8000 1.4000 / r = 0 0
$ octave-cli --quiet subscript.m      # v = 10..50 / v(1)=10 / v(end)=50 / size(5)=1 1 / A(:)' = 1 3 2 4
```

最初に `index.m` と名づけたら `function /work/index.m shadows a core library function` の警告が出たので `subscript.m` にしました。
MATLAB では動かして確かめていません。
