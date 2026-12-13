# コンテナ内で bash -s に流して使う。
cd /work
apl --version | sed -n 3,4p
for f in hello iota order primes table stats; do echo "--- $f"; apl -s -f $f.apl </dev/null; done
