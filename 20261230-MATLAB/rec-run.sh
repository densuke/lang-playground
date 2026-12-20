# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> run
# リタイムに使った値 (2026-12-20 の trend.srt の台詞の時刻に合わせた。台詞の時刻が動いたら合わせ直す):
#   python3 retime-cast.py run.cast 42.5 0.5 18.7 24.0 27.2 38.2
# 画面を細かく見せるため octave-cli を毎回起動する (起動は 1 秒ほど)。
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/*.m /tmp/ && cd /tmp
clear_screen
step 'octave-cli --version | head -1' 3.5
clear_screen
step 'cat hello.m' 5
clear_screen
step 'octave-cli --quiet hello.m' 5
clear_screen
step 'cat fib.m' 9
clear_screen
step 'octave-cli --quiet fib.m' 8
printf '\n$ '
