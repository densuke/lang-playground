# コンテナ内で bash -s に流して使う。生成物は /tmp へ出す (demo/ を汚さない)
set -u
cp /work/*.sql /tmp/ && cd /tmp
sqlite3 --version
echo "--- hello"; sqlite3 :memory: < hello.sql
echo "--- fib (再帰 CTE)"; sqlite3 -header -column :memory: < fib.sql
echo "--- emp (表を作る)"; sqlite3 emp.db < emp.sql && echo ok
echo "--- avg (GROUP BY / HAVING)"; sqlite3 -header -column emp.db < avg.sql
echo "--- null"; sqlite3 -header -column -nullvalue NULL emp.db < null.sql
