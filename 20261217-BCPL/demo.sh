# コンテナ内で bash -s に流して使う。コンパイル結果は /tmp/cin へ出す (demo/ を汚さない)
set -u
cd /work
echo | cintsys | head -2
for p in hello fib typeless array coro; do echo "--- $p"; bcpl-run $p.b; done
