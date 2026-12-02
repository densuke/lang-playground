# OCaml の実験環境 (2026-12-14 「古今東西 プログラミング言語紹介」)
#
# 公式イメージ ocaml/opam (Debian 13 + OCaml 5.5 のスイッチ入り) を使う。arm64 / amd64 の両方が配られている。
# マニフェスト (index) の digest で固定する。
FROM ocaml/opam:debian-13-ocaml-5.5@sha256:cdabaccf75f1ebf74d1b5e3f3881140693d834b6f22518dace18fbf1e0307f41 AS runtime

ENV LANG=C.UTF-8
WORKDIR /work
CMD ["bash"]
