set -u
cd /work
echo '### 1. 見えないプログラム (45 バイト。画面には何も見えない)'
cat hi.ws
wc -c hi.ws
echo '### 2. 見えるようにする (^I はタブ、$ は改行)'
cat -A hi.ws
echo '### 3. 動かす'
wspace hi.ws; echo "終了コード=$?"
echo '### 4. 空白・タブ・改行以外は無視される (コメントを書ける)'
cat -A hi_commented.ws
tr -cd ' \t\n' < hi_commented.ws | cmp - hi.ws && echo '空白だけ取り出すと hi.ws と同じ'
wspace hi_commented.ws; echo "終了コード=$?"
echo '### 5. 説明書の HTML が、そのままプログラム (作者の [Fact|Tut]orial)'
echo 5 | wspace /opt/wspace-0.3/docs/tutorial.html; echo "終了コード=$?"
echo '### 6. ループと再帰: ハノイの塔 (作者の例題、3 枚)'
echo 3 | wspace /opt/wspace-0.3/examples/hanoi.ws; echo "終了コード=$?"
echo '### 7. つまずき 1: 行末の空白を削る整形をかけると、何も出さずに正常終了する'
sed 's/[ \t]*$//' hi.ws > /tmp/stripped.ws
wspace /tmp/stripped.ws; echo "終了コード=$?"
echo '### 8. つまずき 2: タブを空白に変えると、命令として読めない'
expand hi.ws > /tmp/expanded.ws
wspace /tmp/expanded.ws 2>&1 | head -1; echo "終了コード=${PIPESTATUS[0]}"
echo '### 9. つまずき 3: コメントに空白を書くと、その空白が命令になる (0.3 では黙って別の結果になる)'
cat -A hi_oops.ws | head -2
wspace hi_oops.ws; echo "終了コード=$?"
wspace-02 hi_oops.ws 2>&1 | head -1; echo "終了コード=${PIPESTATUS[0]}"
echo '### 10. つまずき 4: 終わりの命令 (LLL) を忘れる'
wspace hi_noend.ws 2>&1 | head -2; echo "終了コード=${PIPESTATUS[0]}"
echo '### 11. 0.3 で加わった命令 copy。0.3 の wspace は動かし、0.2 の wspace-02 は読めない'
wspace hi_copy.ws; echo "終了コード=$?"
wspace-02 hi_copy.ws 2>&1 | head -1; echo "終了コード=${PIPESTATUS[0]}"
