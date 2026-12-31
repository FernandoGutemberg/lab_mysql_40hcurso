-- 1. Seleciona o banco (sempre primeiro)
USE cadastro;

-- 2. Mostra a estrutura da tabela
DESCRIBE pessoas;

-- 3. Cria a coluna profissao depois de nome
-- (só rode se ela ainda não existir)
-- ALTER TABLE pessoas
-- ADD COLUMN profissao VARCHAR(10) AFTER nome;

-- 4. Cria a coluna codigo como primeira da tabela
-- (só funciona uma vez)
-- ALTER TABLE pessoas
-- ADD COLUMN codigo INT FIRST;

-- 5. APAGA a coluna profissao e os dados dela
-- ALTER TABLE pessoas
-- DROP COLUMN profissao;

-- 6. Mostra todos os registros
SELECT * FROM pessoas;