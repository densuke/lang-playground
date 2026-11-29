# Oz の実験環境 (2026-12-10 「古今東西 プログラミング言語紹介」)
#
# 処理系は Mozart Programming System 2 (Oz の処理系)。Debian / Ubuntu のパッケージには無く、
# 公式の配布物 (v2.0.1, 2018) は x86_64 のみ。linux/arm64 は 2026-11-12 に master へ入った
# 対応 (PR #357 ほか) 以降のソースからビルドする。コミットを固定する (git のコミット ID は内容の
# ハッシュ。サブモジュールも親のコミットが固定する)。ビルドに約 10 分かかるので、完成した
# /opt/mozart だけを実行用イメージへ持ち出す。
ARG MOZART_COMMIT=9053bd411a980a23283ff4564ee39a7ab9fd5b58

FROM debian:trixie-slim@sha256:62bd423aeee912639ca8ee681c2b762cb3e25137e0a92b20be455898a9f034ad AS build
ARG MOZART_COMMIT
ENV DEBIAN_FRONTEND=noninteractive
RUN <<'SH'
    set -eux
    apt-get update -qq
    apt-get install -y --no-install-recommends \
        ca-certificates git cmake ninja-build g++ make \
        libboost-all-dev libgmp-dev tcl8.6-dev tk8.6-dev emacs-nox dpkg-dev curl
SH

# ブートコンパイラ (Scala / sbt 1.6.2) は JDK 21 のクラスファイルを読めず失敗する。公式 CI と同じ 17 を、
# Eclipse Temurin の配布物 (sha256 検証) で入れる。
ENV JAVA_HOME=/opt/jdk17
ENV PATH=/opt/jdk17/bin:$PATH
RUN <<'SH'
    set -eux
    base=https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.21.1%2B2
    case "$(uname -m)" in
        aarch64) f=OpenJDK17U-jdk_aarch64_linux_hotspot_17.0.21.1_2.tar.gz; sum=1d808f4b558e9de63d8ba3ead21ffc8b9de204894eff3c19d52c1480aa17cc58 ;;
        x86_64)  f=OpenJDK17U-jdk_x64_linux_hotspot_17.0.21.1_2.tar.gz;     sum=0b0ac5eab6db6abaec68c9913bcddb31321e5da411c45073d520d9c125e6f7b4 ;;
        *) echo "未対応のアーキテクチャ: $(uname -m)" >&2; exit 1 ;;
    esac
    curl -fsSL -o /tmp/jdk.tgz "$base/$f"
    echo "$sum  /tmp/jdk.tgz" | sha256sum -c -
    mkdir /opt/jdk17
    tar -xzf /tmp/jdk.tgz -C /opt/jdk17 --strip-components=1
    rm /tmp/jdk.tgz
    java -version
SH

RUN <<'SH'
    set -eux
    git clone -q https://github.com/mozart/mozart2.git /src
    cd /src
    git checkout -q "$MOZART_COMMIT"
    git submodule update --init --recursive -q
SH

WORKDIR /src
RUN cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/opt/mozart
RUN cmake --build build
RUN cmake --install build

FROM debian:trixie-slim@sha256:62bd423aeee912639ca8ee681c2b762cb3e25137e0a92b20be455898a9f034ad AS runtime
ENV LANG=C.UTF-8
RUN <<'SH'
    set -eux
    apt-get update -qq
    apt-get install -y --no-install-recommends libgmp10 tcl8.6 tk8.6 libboost-thread1.83.0
    rm -rf /var/lib/apt/lists/*
SH

COPY --from=build /opt/mozart /opt/mozart
ENV PATH=/opt/mozart/bin:$PATH
WORKDIR /work
CMD ["bash"]
