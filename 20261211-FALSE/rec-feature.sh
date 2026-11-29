# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 52.5 0.3 10.4 16.0 22.5 26.6 33.0 44.0
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat lambda.f' 5
clear_screen
step 'false-int -q lambda.f' 4
clear_screen
step 'cat square.f' 6
clear_screen
step 'false-int -q square.f' 5
clear_screen
step 'cat /opt/False12b/examples/prime.f' 7
clear_screen
step 'false-int -q /opt/False12b/examples/prime.f' 9
clear_screen
step 'cat bad.f; false-int -q bad.f' 9
printf '\n$ '
