-- =====================================================
-- Inserção de dados de teste
-- Execute depois de Tabelas/01_create_tables.sql
-- =====================================================

INSERT INTO aluno (matricula, nome, email, telefone) VALUES
(1001, 'Ana Souza',    'ana.souza@escola.com',    '79 99999-0001'),
(1002, 'Bruno Lima',   'bruno.lima@escola.com',   '79 99999-0002'),
(1003, 'Carla Santos', 'carla.santos@escola.com', '79 99999-0003'),
(1004, 'Diego Alves',  'diego.alves@escola.com',  '79 99999-0004'),
(1005, 'Elisa Rocha',  'elisa.rocha@escola.com',  '79 99999-0005');

INSERT INTO livro (codigo, titulo, autor, ano_publicacao) VALUES
(1, 'Dom Casmurro',      'Machado de Assis',  1899),
(2, 'Capitães da Areia', 'Jorge Amado',       1937),
(3, 'O Cortiço',         'Aluísio Azevedo',   1890),
(4, 'Vidas Secas',       'Graciliano Ramos',  1938),
(5, 'A Hora da Estrela', 'Clarice Lispector', 1977);

INSERT INTO emprestimo (matricula, codigo, data_emprestimo, data_devolucao_prevista, data_devolucao) VALUES
(1001, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
(1001, 2, '2026-10-20', '2026-11-03', '2026-11-05'),
(1002, 3, '2026-11-02', '2026-11-16', '2026-11-15'),
(1003, 1, '2026-11-10', '2026-11-24', NULL),
(1004, 4, '2026-11-18', '2026-12-02', NULL),
(1001, 1, '2026-11-25', '2026-12-09', NULL);

-- Conferência
SELECT * FROM aluno;
SELECT * FROM livro;
SELECT * FROM emprestimo;
