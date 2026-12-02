# コンテナ内で bash -s に流して使う
set -u
cd /work
snobol4 -v
echo "--- hello"; snobol4 hello.sno
echo "--- fib"; snobol4 fib.sno
echo "--- date (パターンで年月日を取り出す)"; snobol4 date.sno
echo "--- expr (文法をパターンにする)"; snobol4 expr.sno < formulas.txt
echo "--- words (単語を数える)"; snobol4 words.sno < words.txt
echo "--- pitfall (わざと失敗する)"; snobol4 pitfall.sno; echo "rc=$?"
echo "--- pitfall2 (文を 1 桁目から書く)"; snobol4 pitfall2.sno; echo "rc=$?"
