-- Mostra a estrutura da tabela
DESCRIBE pessoas;

-- Adiciona a coluna profissao
ALTER TABLE pessoas
ADD COLUMN profissao VARCHAR(10);

-- Remove a coluna profissao
ALTER TABLE pessoas
DROP COLUMN profissao;

/* Mostra todos os
   registros da tabela */
SELECT * FROM pessoas;