# BCPL の実験環境 (2026-12-17 「古今東西 プログラミング言語紹介」)
#
# 処理系は作者 Martin Richards が配布する BCPL Cintcode システム (32 ビット版)。
# 配布ページは「個人・学術目的なら無償」と書くが再配布の条件は明示されていないため、
# リポジトリには同梱せず、ビルド時に作者のサイトから取得して sha256 を検証する。
# 作者が bcpl.tgz を差し替えると検証が失敗する (その場合は BCPL_SHA256 を取り直す)。
# ベースは Debian 13 (trixie-slim)。マニフェスト (index) の digest で固定する。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS runtime

ARG BCPL_URL=https://www.cl.cam.ac.uk/~mr10/BCPL/bcpl.tgz
ARG BCPL_SHA256=3bb90e3faadd651a3089bcca9a7708085c0703028f9caa14744e1fc2cf030b20

ENV BCPLROOT=/opt/BCPL/cintcode \
    BCPLPATH=/opt/BCPL/cintcode/cin \
    BCPLHDRS=/opt/BCPL/cintcode/g \
    BCPLSCRIPTS=/opt/BCPL/cintcode/s \
    PATH=/opt/BCPL/cintcode/bin:${PATH} \
    LANG=C.UTF-8

# hadolint ignore=DL3008,DL4006
RUN <<'EOF_RUN'
    set -eux
    apt-get update
    apt-get install -y --no-install-recommends build-essential ca-certificates curl
    curl -fsSL -o /tmp/bcpl.tgz "${BCPL_URL}"
    echo "${BCPL_SHA256}  /tmp/bcpl.tgz" | sha256sum -c -
    tar xzf /tmp/bcpl.tgz -C /opt
    rm /tmp/bcpl.tgz
    make -C /opt/BCPL/cintcode sys
    rm -rf /var/lib/apt/lists/*
EOF_RUN

COPY bcpl-run /usr/local/bin/bcpl-run
WORKDIR /work
CMD ["bash"]
