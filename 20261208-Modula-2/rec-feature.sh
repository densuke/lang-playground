# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat Stack.def' 9
clear_screen
step 'gm2 -c Stack.mod -o /tmp/Stack.o && gm2 -o /tmp/UseStack UseStack.mod /tmp/Stack.o && /tmp/UseStack' 8
clear_screen
step "sed -n '/^TYPE/,/^   d := n/p' Range.mod" 8
clear_screen
step 'gm2 -o /tmp/Range0 Range.mod && /tmp/Range0' 8
clear_screen
step 'gm2 -fsoft-check-all -o /tmp/Range Range.mod && /tmp/Range 2>&1 | cut -c1-66' 9
printf '\n$ '
