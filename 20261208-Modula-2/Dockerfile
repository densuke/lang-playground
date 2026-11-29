# Modula-2 の実験環境 (2026-12-08 「古今東西 プログラミング言語紹介」)
#
# GNU Modula-2 (gm2) は GCC に統合されている (GCC 13 以降)。Debian 13 (trixie) の gm2 パッケージを使う。
# ベースは debian:trixie-slim のマニフェスト (index) の digest で固定。arm64 / amd64 の両方が配られている。
# gm2 の版は apt で固定する (GCC 14.2.0 系)。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS runtime

ENV LANG=C.UTF-8 DEBIAN_FRONTEND=noninteractive
RUN <<EOS
    set -eux
    apt-get update
    apt-get install -y --no-install-recommends gm2=4:14.2.0-1 gm2-14=14.2.0-19 libgm2-14-dev=14.2.0-19
    rm -rf /var/lib/apt/lists/*
EOS

WORKDIR /work
CMD ["bash"]
