# コンテナ内で bash -s に流して使う。コンパイル結果 (.ozf) は /tmp へ出す (demo/ を汚さない)
set -u
cd /work
run() { ozc -c "$1.oz" -o "/tmp/$1.ozf" && ozengine "/tmp/$1.ozf"; }
echo "--- version"; run version
echo "--- hello"; run hello
echo "--- fib"; run fib
echo "--- bind (1 回しか束縛できない)"; run bind
echo "--- dataflow (束縛されるまで待つ)"; run dataflow
echo "--- stream (流れを 2 本つなぐ)"; run stream
echo "--- lazy (必要になるまで計算しない)"; run lazy
