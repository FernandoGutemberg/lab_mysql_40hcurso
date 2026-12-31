DESCRIBE pessoas;

USE cadastro;

ALTER TABLE pessoas
ADD COLUMN profissao VARCHAR(10) AFTER nome;

ALTER TABLE pessoas
DROP COLUMN profissao;

SELECT * FROM pessoas;