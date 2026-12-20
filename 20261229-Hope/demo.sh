# コンテナ内で bash -s に流して使う。生成物は作らない (demo/ を汚さない)
set -u
cd /work
for f in hello fib tree typeerr lazy; do
    echo "--- $f"; hope < $f.hop
done
