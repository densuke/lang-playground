# コンテナ内で bash -s に流して使う。jar は /tmp へ出す (demo/ を汚さない)
set -u
cd /work
kotlinc -version
echo "--- hello"; kotlinc hello.kt -include-runtime -d /tmp/h.jar && java -jar /tmp/h.jar
echo "--- nullsafe (null 安全)"; kotlinc nullsafe.kt -include-runtime -d /tmp/n.jar && java -jar /tmp/n.jar
echo "--- shapes (sealed / data class / when)"; kotlinc shapes.kt -include-runtime -d /tmp/s.jar && java -jar /tmp/s.jar
echo "--- jar の大きさ"; ls -l /tmp/h.jar
