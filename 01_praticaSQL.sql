CREATE DATABASE cadastro;
USE cadastro;
CREATE TABLE pessoas (
  nome VARCHAR(30),
  idade TINYINT
);
INSERT INTO pessoas VALUES ('Fernando', 30);
SELECT * FROM pessoas;