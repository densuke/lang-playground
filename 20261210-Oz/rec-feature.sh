# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat dataflow.oz' 11
clear_screen
step 'ozc -c dataflow.oz -o /tmp/d.ozf && ozengine /tmp/d.ozf' 6
clear_screen
step 'ozc -c bind.oz -o /tmp/b.ozf && ozengine /tmp/b.ozf' 8
clear_screen
step 'ozc -c stream.oz -o /tmp/s.ozf && ozengine /tmp/s.ozf' 9
printf '\n$ '
