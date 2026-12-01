# Banco de Dados - Sistema de Biblioteca Escolar

Projeto de modelagem e implementação de banco de dados da squad **[NOME DA SQUAD]**, desenvolvido no **Curso Jovem Tech**.

## Sobre o projeto

O sistema controla os empréstimos de livros de uma biblioteca escolar. Ele registra os **alunos**, os **livros** do acervo e cada **empréstimo**, com as datas de retirada, de devolução prevista e de devolução efetiva.

**Regras de negócio**
- Um aluno pode pegar vários livros emprestados (ou nenhum).
- Um livro pode ser emprestado várias vezes ao longo do tempo (ou nunca).
- O mesmo aluno pode pegar o mesmo livro mais de uma vez, por isso o empréstimo tem identificador próprio.
- A data de devolução fica vazia enquanto o livro não é devolvido.

## Links

- **Modelo no BR Modelo Web:** [https://app.brmodeloweb.com/publicview/6b0e34c2b4a2722830bd6d5a]
- **Banco no Supabase:** [https://supabase.com/dashboard/project/vncwhqouhkcguszsqlly/database/schemas]

## Modelagem

| Etapa | Descrição |
|---|---|
| Conceitual | Entidades ALUNO e LIVRO ligadas pelo relacionamento N:N EMPRESTA, com cardinalidade (0,N) nos dois lados |
| Lógico | O relacionamento N:N virou a tabela EMPRESTIMO, com chaves estrangeiras para ALUNO e LIVRO |
| Físico | Implementado em PostgreSQL no Supabase |

### Tabelas

| Tabela | Colunas |
|---|---|
| **aluno** | **matricula** (PK), nome, email, telefone |
| **livro** | **codigo** (PK), titulo, autor, ano_publicacao |
| **emprestimo** | **id_emprestimo** (PK), matricula (FK → aluno), codigo (FK → livro), data_emprestimo, data_devolucao_prevista, data_devolucao |

## Estrutura de pastas

```
Banco de Dados/
├── Diagrama Conceitual/          prints do diagrama conceitual
├── Modelo Lógico/                prints do modelo lógico
├── Modelo Esquema no Supabase/   prints do esquema no Supabase
├── Tabelas/                      01_create_tables.sql (CREATE TABLE com constraints)
├── Testes/                       02_insert_into.sql e 03_alter_table.sql
├── Dados/                        prints das tabelas com dados inseridos
└── README.md
```

## Como executar

No **SQL Editor** do Supabase, execute os scripts nesta ordem:

1. `Tabelas/01_create_tables.sql`
2. `Testes/02_insert_into.sql`
3. `Testes/03_alter_table.sql`

## Equipe

- [NOME 1]
- [NOME 2]
- [NOME 3]

Obs.: no BR Modelo Web os tipos das colunas aparecem como INT, por limitação da ferramenta. Os tipos reais (VARCHAR, DATE etc.) estão em Tabelas/01_create_tables.sql e no esquema do Supabase.