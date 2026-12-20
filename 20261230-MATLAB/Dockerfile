# MATLAB (GNU Octave) の実験環境 (2026-12-30 「古今東西 プログラミング言語紹介」)
#
# MATLAB は商用製品でコンテナでは動かせない。互換を目指す GNU Octave を使う。
# Debian trixie の apt が配る octave-cli パッケージ (GUI なし)。
# ベースイメージはマニフェスト (index) の digest で固定する。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

RUN apt-get update && apt-get install -y --no-install-recommends \
        octave \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
CMD ["bash"]
