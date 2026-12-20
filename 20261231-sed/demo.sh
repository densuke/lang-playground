# コンテナ内で bash -s に流して使う。生成物は出さない (demo/ を汚さない)
set -u
cd /work
sed --version | head -n 1
dpkg -s sed | grep ^Version
echo "--- s"; sed 's/world/sed/' greet.txt
echo "--- -n 2,3p"; sed -n '2,3p' list.txt
echo "--- /^#/d"; sed '/^#/d' list.txt
echo "--- tac (hold space)"; sed -n '1!G;h;$p' list.txt
echo "--- comma.sed (label + t)"; sed -f comma.sed nums.txt
echo "--- ="; sed -n '$=' list.txt
