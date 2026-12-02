# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (台詞の時刻に合わせる。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast <終了時刻> <ステップ1の開始秒> ...
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat hello.bf' 5
clear_screen
step 'bef hello.bf' 5
clear_screen
step 'cat count.bf' 6
clear_screen
step 'bef -q count.bf' 5
printf '\n$ '
