# コンテナ内で bash -s に流して使う。
set -u
cd /work
lean --version
echo "--- hello (lean --run)"; lean --run hello.lean
echo "--- zero_add (帰納法。通る)"; lean zero_add.lean
echo "--- wrong (わざと途中で止める。エラーで止まる)"; lean wrong.lean; echo "rc=$?"
echo "--- add_comm (omega)"; lean add_comm.lean
echo "--- list_length"; lean list_length.lean
