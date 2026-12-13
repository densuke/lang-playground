# コンテナ内で sh -s に流して使う。生成物は /tmp へ出す (demo/ を汚さない)
set -u
cd /work
ponyc --version
echo "--- hello"; ponyc -V0 -o /tmp hello && /tmp/hello
echo "--- fib"; ponyc -V0 -o /tmp fib && /tmp/fib
echo "--- share (iso を渡す)"; ponyc -V0 -o /tmp share && /tmp/share
echo "--- leak (consume したあとに使う: コンパイルエラー)"; ponyc -V0 -o /tmp leak
echo "--- race (ref を渡す: コンパイルエラー)"; ponyc -V0 -o /tmp race
echo "--- frozen (val を書き換える: コンパイルエラー)"; ponyc -V0 -o /tmp frozen
echo "--- 実行ファイル"; ls -l /tmp/hello
