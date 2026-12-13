# SQL の実験環境 (2026-12-21 「古今東西 プログラミング言語紹介」)
#
# 処理系は SQLite。Debian trixie の apt が配る sqlite3 (コマンドラインシェル) を使う。
# サーバーを立てずに、1 つのコマンドで SQL を流せる。
# ベースイメージはマニフェスト (index) の digest で固定する。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

RUN apt-get update && apt-get install -y --no-install-recommends \
        sqlite3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
CMD ["bash"]
