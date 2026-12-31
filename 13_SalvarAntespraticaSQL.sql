USE cadastro;

-- Troca os valores NULL por texto vazio
UPDATE pessoas
SET profissao = ''
WHERE id > 0 AND profissao IS NULL;

-- Aumenta para 20 caracteres e não aceita mais NULL
ALTER TABLE pessoas
MODIFY COLUMN profissao VARCHAR(20) NOT NULL DEFAULT '';

-- Cria a coluna codigo no início
ALTER TABLE pessoas
ADD COLUMN codigo INT FIRST;

-- Mostra os registros
SELECT * FROM pessoas;