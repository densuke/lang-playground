set -u
cd /work
echo '### 1. Hello, World! (バナーが出る。-q で消せる)'
cat hello.f
false-int hello.f
echo
echo '### 2. 階乗。関数を変数 f に入れて、自分自身を呼ぶ'
cat fac.f
false-int -q fac.f
echo
echo '### 3. 関数は値。変数に入れて呼ぶ'
cat lambda.f
false-int -q lambda.f
echo
echo '### 4. while (#) で 1 から 10 の 2 乗'
cat square.f
false-int -q square.f
echo; echo
echo '### 5. 作者の例題 (配布物の examples/prime.f)。終了時にスタックが残るので、この処理系は報告する'
cat /opt/False12b/examples/prime.f
false-int -q /opt/False12b/examples/prime.f
echo
echo '### 6. 入力を写す (copy.f)。ß ではなく B が flush'
echo 'hello' | false-int -q copy.f
echo
echo '### 7. 型の検査。数を関数として呼ぶ'
false-int -q bad.f; echo "終了コード=$?"
