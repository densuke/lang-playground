# Common Lisp (SBCL) の実験環境 (2026-12-23 「古今東西 プログラミング言語紹介」)
#
# Debian 13 (trixie) の公式イメージに、Debian のパッケージ sbcl を入れる。
# ベースはマニフェスト (index) の digest で固定する。sbcl の版は apt が決めるので、動かして確かめた値は README に書く。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS runtime

ENV LANG=C.UTF-8
RUN apt-get update \
    && apt-get install -y --no-install-recommends sbcl \
    && rm -rf /var/lib/apt/lists/*
RUN useradd -m -u 1000 lisp
USER lisp
WORKDIR /work
CMD ["bash"]
