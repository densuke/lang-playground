# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
# リタイムに使った値 (2026-12-20 の trend.srt の台詞の時刻に合わせた。台詞の時刻が動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 53.9 0.5 10.5 28.9 32.5
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/*.m /tmp/ && cd /tmp
clear_screen
step 'cat solve.m' 8
clear_screen
step 'octave-cli --quiet solve.m' 9
clear_screen
step 'cat subscript.m' 8
clear_screen
step 'octave-cli --quiet subscript.m' 10
printf '\n$ '
