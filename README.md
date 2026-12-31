# 🐬 Meus estudos de MySQL

Scripts que escrevi durante o [curso de MySQL](https://www.cursoemvideo.com/curso/mysql/) (40h) do professor Gustavo Guanabara, do Curso em Vídeo.

## 📚 Aulas e progresso

| | Aula | Meus scripts |
|:-:|---|---|
| ✅ | [1 – O que é um Banco de Dados?](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/o-que-e-um-banco-de-dados/) | Teoria |
| ✅ | 2 – Instalando o MySQL com [WAMP](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/instalando-o-mysql-com-wamp/) ou [XAMPP](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/instalando-o-xampp/) | Instalação |
| ✅ | [3 – Criando o primeiro Banco de Dados](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/criando-o-primeiro-banco-de-dados/) | [01](01_praticaSQL.sql), [02](02_praticaSQL.sql) |
| ✅ | [4 – Melhorando a Estrutura do Banco de Dados](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/melhorando-a-estrutura-do-banco-de-dados/) | [03](03_praticaSQL.sql) |
| ✅ | [5 – Inserindo Dados na Tabela (INSERT INTO)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/inserindo-dados-na-tabela-insert-into/) | [04](04_praticaSQL.sql), [05](05_praticaSQL.sql), [06](06_praticaSQL.sql), [07](07_InseridoDadosNaTabelapraticaSQL.sql) |
| ✅ | [6 – Alterando a Estrutura da Tabela (ALTER TABLE e DROP TABLE)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/alterando-a-estrutura-da-tabela-alter-table-e-drop-table/) | [08](08_alter_table.sql) |
| ⬜ | [7 – Manipulando Linhas (UPDATE, DELETE e TRUNCATE)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/manipulando-linhas-update-delete-e-truncate/) | |
| ⬜ | [8 – Gerenciando Cópias de Segurança MySQL](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/gerenciando-copias-de-seguranca-mysql/) | |
| ⬜ | [9 – PHPMyAdmin (Parte 1)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/phpmyadmin-parte-1/) | |
| ⬜ | [10 – PHPMyAdmin (Parte 2)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/phpmyadmin-parte-2/) | |
| ⬜ | [Exercício para curso de MySQL](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/exercicio-para-curso-de-mysql/) | |
| ⬜ | [11 – SELECT (Parte 1)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/select-parte-1/) | |
| ⬜ | [12 – SELECT (Parte 2)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/select-parte-2/) | |
| ⬜ | [13 – SELECT (Parte 3)](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/select-parte-3/) | |
| ⬜ | [14 – Modelo Relacional](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/modelo-relacional/) | |
| ⬜ | [15 – Chaves Estrangeiras e JOIN](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/chaves-estrangeiras-e-join/) | |
| ⬜ | [16 – INNER JOIN com várias tabelas](https://www.cursoemvideo.com/curso/mysql/aulas/banco-de-dados/modulos/inner-join-com-varias-tabelas/) | |

## 🛠️ Ambiente

- MySQL Community Server 26.10
- MySQL Workbench
- Windows

O curso usa o WAMP. Eu instalei o MySQL Server direto, sem WAMP nem XAMPP.

## 🗂️ Tabela `pessoas`

Estrutura no banco `cadastro`, já com a coluna `profissao` criada na Aula 6:

| Coluna | Tipo | Aceita NULL | Padrão |
|---|---|:-:|---|
| `id` (chave primária) | `INT AUTO_INCREMENT` | Não | |
| `nome` | `VARCHAR(30)` | Não | |
| `profissao` | `VARCHAR(10)` | Sim | `NULL` |
| `nascimento` | `DATE` | Sim | `NULL` |
| `sexo` | `ENUM('M','F')` | Sim | `NULL` |
| `peso` | `DECIMAL(5,2)` | Sim | `NULL` |
| `altura` | `DECIMAL(3,2)` | Sim | `NULL` |
| `nacionalidade` | `VARCHAR(20)` | Sim | `'Brasil'` |

O script [08](08_alter_table.sql) continua a partir daqui: aumenta `profissao` para `VARCHAR(20)` e cria a coluna `codigo`.

## 💡 Erros que encontrei e o que aprendi

| Problema | Causa | Solução |
|---|---|---|
| Erro 1046: `No database selected` | Faltou escolher o banco | Rodar `USE cadastro;` primeiro, em cada nova conexão |
| Erro 1060: `Duplicate column name` | A coluna já existia | Rodar o `ADD COLUMN` uma vez só e conferir antes com `DESCRIBE pessoas;` |
| A coluna criada não aparecia no `SELECT` | O `DROP COLUMN` vinha logo depois do `ADD COLUMN` | Rodar um comando por vez |
| Comentário com `//` dava erro | O MySQL não usa `//` | Usar `-- `, `#` ou `/* */` |

`DESCRIBE` mostra a **estrutura** da tabela. `SELECT * FROM` mostra os **registros**.

## 📄 Licença

[MIT](LICENSE)
