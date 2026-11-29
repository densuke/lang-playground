# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat nullsafe.kt' 9
clear_screen
step 'kotlinc nullsafe.kt -include-runtime -d /tmp/n.jar' 0.5
step 'java -jar /tmp/n.jar' 7
clear_screen
step "head -3 shapes.kt" 8
clear_screen
step "sed -n '/^fun describe/,\$p' shapes.kt" 10
clear_screen
step 'kotlinc shapes.kt -include-runtime -d /tmp/s.jar' 0.5
step 'java -jar /tmp/s.jar' 9
printf '\n$ '
