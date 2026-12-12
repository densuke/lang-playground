# APL の実験環境 (2026-12-22 「古今東西 プログラミング言語紹介」)
#
# 処理系は GNU APL 2.0 (GPL v3)。Debian trixie に apl パッケージが無いので、ftp.gnu.org の
# 配布物を sha256 で固定してソースからビルドする。
# Dyalog APL は個人・非商用なら無償だが、再配布やコンテナへの同梱に条件がありうるので使わない。
FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS build

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        g++ make curl ca-certificates libncurses-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
# hadolint ignore=DL4006
RUN curl -fsSLO https://ftp.gnu.org/gnu/apl/apl-2.0.tar.gz \
    && echo "24bbb744fce47e62837234a053bdeecee51b9ea61c82c79f7cc191bc6a54c0a1  apl-2.0.tar.gz" | sha256sum -c - \
    && tar xzf apl-2.0.tar.gz
WORKDIR /src/apl-2.0
RUN ./configure --prefix=/opt/apl >/dev/null && make -j4 >/dev/null 2>&1 && make install >/dev/null

FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS runtime

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        libstdc++6 libncurses6 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=build /opt/apl /opt/apl
ENV PATH=/opt/apl/bin:$PATH LANG=C.UTF-8 TERM=xterm
WORKDIR /work
CMD ["bash"]
