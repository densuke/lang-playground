#!/bin/sh
# このフォルダの .ws を作り直す。Whitespace のソースは見えないので、エディタで書かずに
# 「S=空白 T=タブ L=改行」の文字列を printf で出し、tr で本物の空白・タブ・改行へ置き換える。
# コメントは小文字だけ・空白なし (空白は命令になるので、コメントに入れてはいけない)。
set -eu
cd "$(dirname "$0")"
ws() { tr 'STL' ' \t\n'; }

# 命令 (Brady と Morris の仕様)
#   数を積む   SS + 符号(S=正) + 2進数(S=0 T=1) + L
#   1文字出す  TLSS
#   終わる     LLL
H='SSSTSSTSSSL'   # 72  = 'H'
I='SSSTTSTSSTL'   # 105 = 'i'
N='SSSTSTSL'      # 10  = 改行
OUT='TLSS'

# 1. Hi を出す 45 文字。コメントなし。画面には何も見えない
printf '%s' "$H$OUT$I$OUT$N$OUT" 'LLL' | ws > hi.ws

# 2. 同じプログラムに、命令の合間へコメントを書いたもの。コメントは無視される
printf '%s' "push_72_h:" "$H" "out:" "$OUT" "push_105_i:" "$I" "out:" "$OUT" \
    "push_10_newline:" "$N" "out:" "$OUT" "end:" 'LLL' | ws > hi_commented.ws

# 3. コメントに空白を入れてしまった失敗例 ("print it:" の空白が命令として読まれる)
printf '%s' "$H" "print" 'S' "it:" "$OUT" "$I" "$OUT" "$N" "$OUT" 'LLL' | ws > hi_oops.ws

# 4. 終わりの命令 (LLL) を忘れた失敗例
printf '%s' "$H$OUT$I$OUT$N$OUT" | ws > hi_noend.ws

# ループ (ラベルとジャンプ) の例は、作者の配布物 /opt/WSpace/count.ws (1 から 10 まで数える) を使う。

# 5. 0.3 で加わった命令 copy (STS + 数) を使う。97 と 98 を積み、1 つ下の 97 を上へ複写して 3 つ出す。
#    0.3 の wspace では "aba" と出る。0.2 の wspace-02 は未知の命令として止まる
A='SSSTTSSSSTL'   # 97  = 'a'
B='SSSTTSSSTSL'   # 98  = 'b'
COPY1='STSSTL'    # copy 1 (番号は先頭が 0)
printf '%s' "$A$B$COPY1" "$OUT$OUT$OUT" "$N$OUT" 'LLL' | ws > hi_copy.ws
