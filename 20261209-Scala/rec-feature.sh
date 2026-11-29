# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step "sed -n '2,12p' expr.scala" 11
clear_screen
step 'scala run expr.scala' 6
clear_screen
step 'scala run expr_missing.scala 2>&1' 10
clear_screen
step 'scala run words.scala' 8
clear_screen
step 'scala run interop.scala' 8
printf '\n$ '
