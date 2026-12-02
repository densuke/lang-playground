set -u
cd /work
echo '### 1. Hello, World! (起動表示が出る。-q で消せる)'
cat hello.bf
bef hello.bf
echo
echo '### 2. カウントダウン (2 行のループ)'
cat count.bf
bef -q count.bf
echo; echo
echo '### 3. 自己書き換え。p で盤面に書き込む (出力は無い。-d で見ると階段ができる)'
cat stairs.bf
bef -q stairs.bf; echo "終了コード=$?"
echo
echo '### 4. 空のスタックから取り出すと 0'
printf '%s\n' '.@' > /tmp/empty.bf
bef -q /tmp/empty.bf
echo; echo
echo '### 5. 9 より大きい数は計算で作る (9*9 + 7*6 = 123)'
printf '%s\n' '99*76*+.@' > /tmp/n123.bf
bef -q /tmp/n123.bf
echo; echo
echo '### 6. 93 版に Funge-98 の命令を与える'
cat funge98.bf
bef funge98.bf; echo "終了コード=$?"
