-- null.sql: NULL は「値がない」
SELECT NULL = NULL AS equal, NULL IS NULL AS is_null;
SELECT count(*), count(salary) FROM emp;
SELECT name FROM emp WHERE salary IS NULL;
