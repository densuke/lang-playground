# Pony の実験環境 (2026-12-24 「古今東西 プログラミング言語紹介」)
#
# 公式イメージ ghcr.io/ponylang/ponyc (ponyc 0.78.2) を使う。arm64 / amd64 の両方が配られている。
# Docker Hub の ponylang/ponyc は 2023 年で止まっており amd64 のみなので使わない。
# マニフェスト (index) の digest で固定する。
FROM ghcr.io/ponylang/ponyc:0.78.2@sha256:d306c5a98c5bf1c36e8471f8bbacafa80d36412c049c4cde9242f4a6c790615a AS runtime

ENV LANG=C.UTF-8
WORKDIR /work
CMD ["sh"]
