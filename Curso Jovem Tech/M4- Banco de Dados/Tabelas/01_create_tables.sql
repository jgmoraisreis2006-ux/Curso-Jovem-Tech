-- =====================================================
-- Sistema de Biblioteca Escolar - Criação das tabelas
-- Banco: PostgreSQL (Supabase)
-- =====================================================

CREATE TABLE aluno (
    matricula  INT          CONSTRAINT pk_aluno PRIMARY KEY,
    nome       VARCHAR(100) CONSTRAINT nn_aluno_nome NOT NULL,
    email      VARCHAR(100) CONSTRAINT uq_aluno_email UNIQUE,
    telefone   VARCHAR(20)
);

CREATE TABLE livro (
    codigo          INT          CONSTRAINT pk_livro PRIMARY KEY,
    titulo          VARCHAR(150) CONSTRAINT nn_livro_titulo NOT NULL,
    autor           VARCHAR(100),
    ano_publicacao  INT
);

CREATE TABLE emprestimo (
    id_emprestimo            INT GENERATED ALWAYS AS IDENTITY,
    matricula                INT  NOT NULL,
    codigo                   INT  NOT NULL,
    data_emprestimo          DATE NOT NULL DEFAULT CURRENT_DATE,
    data_devolucao_prevista  DATE NOT NULL,
    data_devolucao           DATE,

    CONSTRAINT pk_emprestimo PRIMARY KEY (id_emprestimo),
    CONSTRAINT fk_emprestimo_aluno FOREIGN KEY (matricula)
        REFERENCES aluno (matricula) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_emprestimo_livro FOREIGN KEY (codigo)
        REFERENCES livro (codigo) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_emprestimo_prevista CHECK (data_devolucao_prevista >= data_emprestimo),
    CONSTRAINT ck_emprestimo_devolucao CHECK (data_devolucao IS NULL OR data_devolucao >= data_emprestimo)
);
