# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 39.1 0.5 7.5 17.5 24.8
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'sbcl --version' 3.5
clear_screen
step 'cat hello.lisp' 8
clear_screen
step 'sbcl --script hello.lisp' 6
clear_screen
step 'sbcl --noinform --non-interactive --load make-exe.lisp && ls -l /tmp/hello && /tmp/hello' 8
printf '\n$ '
