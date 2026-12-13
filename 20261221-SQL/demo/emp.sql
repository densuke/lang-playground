-- emp.sql: 社員の表を作る (メモリ上)
CREATE TABLE emp (
  name   TEXT,
  dept   TEXT,
  salary INTEGER
);
INSERT INTO emp VALUES
  ('Aki',  'lab',   500),
  ('Ben',  'lab',   600),
  ('Chie', 'sales', 400),
  ('Dai',  'sales', 450),
  ('Eri',  'hr',    NULL);
