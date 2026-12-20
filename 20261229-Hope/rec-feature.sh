# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値: retime-cast.py feature.cast 58.2 0.5 24.0 30.0 34.0 42.0 48.5 (MAIN5 61.2 秒に対し cast 61.2 秒。trend.srt の台詞に合わせた)
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat tree.hop' 9
clear_screen
step 'hope < tree.hop' 6
clear_screen
step 'cat typeerr.hop' 4
clear_screen
step 'hope < typeerr.hop' 8
clear_screen
step 'cat lazy.hop' 6
clear_screen
step 'hope < lazy.hop' 8
printf '\n$ '
