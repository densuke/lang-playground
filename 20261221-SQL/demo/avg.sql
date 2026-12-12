-- avg.sql: 部署ごとの平均と最大
SELECT dept, avg(salary) AS avg, max(salary) AS max
FROM emp
WHERE salary >= 400
GROUP BY dept
HAVING avg(salary) > 450;
