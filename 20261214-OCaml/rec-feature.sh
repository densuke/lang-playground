# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat fib.ml' 8
clear_screen
step 'ocamlc -i fib.ml' 8
clear_screen
step 'sed -n 1,9p shape.ml' 8
clear_screen
step 'ocamlopt shape.ml -o /tmp/shape && /tmp/shape' 6
clear_screen
step 'ocamlopt shape_missing.ml -o /tmp/missing 2>&1 | head -12' 9
printf '\n$ '
