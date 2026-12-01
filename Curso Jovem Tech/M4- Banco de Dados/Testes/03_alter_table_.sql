-- =====================================================
-- Alterações de estrutura (ALTER TABLE)
-- Execute depois de Testes/02_insert_into.sql
-- =====================================================

-- 1. Adicionar nova coluna
ALTER TABLE aluno ADD COLUMN data_nascimento DATE;

-- 2. Adicionar coluna e depois renomear
ALTER TABLE livro ADD COLUMN editora VARCHAR(100);
ALTER TABLE livro RENAME COLUMN editora TO nome_editora;

-- 3. Alterar o tipo de uma coluna
ALTER TABLE aluno ALTER COLUMN telefone TYPE VARCHAR(25);

-- 4. Adicionar constraint CHECK
ALTER TABLE livro ADD CONSTRAINT ck_livro_ano
    CHECK (ano_publicacao BETWEEN 1000 AND 2100);

-- 5. Tornar uma coluna obrigatória
ALTER TABLE livro ALTER COLUMN autor SET NOT NULL;

-- 6. Remover uma coluna (opcional)
-- ALTER TABLE aluno DROP COLUMN data_nascimento;
