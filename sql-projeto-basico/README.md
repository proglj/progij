# Sistema de Gerenciamento de Biblioteca - Projeto SQL

Projeto básico de SQL desenvolvido para demonstrar conceitos fundamentais de banco de dados relacional através de um sistema de gerenciamento de biblioteca.

## Autor
Josiel Lemos Santos

## Descrição do Projeto

Este projeto implementa um banco de dados completo para gerenciar uma biblioteca, incluindo:
- Cadastro de livros, autores e categorias
- Gestão de usuários
- Controle de empréstimos e devoluções
- Consultas avançadas e relatórios

## Estrutura do Banco de Dados

### Tabelas Principais

1. **categorias** - Categorização dos livros
2. **autores** - Informações sobre os autores
3. **livros** - Catálogo completo de livros
4. **usuarios** - Cadastro de usuários da biblioteca
5. **emprestimos** - Registro de empréstimos e devoluções

### Relacionamentos

- Um **autor** pode ter vários **livros** (1:N)
- Uma **categoria** pode ter vários **livros** (1:N)
- Um **livro** pode ter vários **empréstimos** (1:N)
- Um **usuário** pode ter vários **empréstimos** (1:N)

## Estrutura de Arquivos

```
sql-projeto-basico/
├── README.md
├── scripts/
│   ├── 01_create_tables.sql    # Script de criação das tabelas (DDL)
│   ├── 02_insert_data.sql      # Script de inserção de dados (DML)
│   └── 03_queries.sql          # Consultas SQL de exemplo
├── docs/
│   └── GUIA_EXECUCAO.md        # Guia passo a passo
└── diagrams/
    └── modelo_er.txt           # Diagrama Entidade-Relacionamento
```

## Como Executar

### Pré-requisitos

- PostgreSQL 12 ou superior (recomendado)
- MySQL 8.0+ ou MariaDB 10.5+ (compatível com ajustes)
- Cliente SQL (pgAdmin, DBeaver, MySQL Workbench, etc.)

### Passo a Passo

1. **Clone ou baixe este projeto**

2. **Execute os scripts na ordem:**

```sql
-- 1. Criar as tabelas
\i scripts/01_create_tables.sql

-- 2. Inserir dados de exemplo
\i scripts/02_insert_data.sql

-- 3. Executar consultas de exemplo (opcional)
\i scripts/03_queries.sql
```

### Usando psql (PostgreSQL)

```bash
# Conectar ao PostgreSQL
psql -U seu_usuario -d seu_banco

# Executar os scripts
\i sql-projeto-basico/scripts/01_create_tables.sql
\i sql-projeto-basico/scripts/02_insert_data.sql
\i sql-projeto-basico/scripts/03_queries.sql
```

### Usando MySQL

```bash
# Conectar ao MySQL
mysql -u seu_usuario -p seu_banco

# Executar os scripts
source sql-projeto-basico/scripts/01_create_tables.sql;
source sql-projeto-basico/scripts/02_insert_data.sql;
source sql-projeto-basico/scripts/03_queries.sql;
```

## Funcionalidades Implementadas

### DDL (Data Definition Language)
- Criação de tabelas com chaves primárias e estrangeiras
- Constraints (CHECK, UNIQUE, NOT NULL)
- Índices para otimização de consultas
- Comentários em tabelas e colunas

### DML (Data Manipulation Language)
- INSERT de dados em todas as tabelas
- Dados realistas para simulação

### Consultas (Queries)
- SELECT básico e com filtros
- JOINS (INNER, LEFT)
- Funções de agregação (COUNT, SUM, AVG)
- Subconsultas (subqueries)
- GROUP BY e HAVING
- Funções de data
- UNION
- Views

## Exemplos de Consultas

### Listar livros disponíveis com autor
```sql
SELECT l.titulo, a.nome AS autor, l.quantidade_disponivel
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
WHERE l.quantidade_disponivel > 0;
```

### Empréstimos ativos por usuário
```sql
SELECT u.nome, COUNT(e.id_emprestimo) AS total_emprestimos
FROM usuarios u
LEFT JOIN emprestimos e ON u.id_usuario = e.id_usuario
WHERE e.status = 'ATIVO'
GROUP BY u.nome;
```

### Livros mais emprestados
```sql
SELECT l.titulo, COUNT(e.id_emprestimo) AS total_emprestimos
FROM livros l
LEFT JOIN emprestimos e ON l.id_livro = e.id_livro
GROUP BY l.titulo
ORDER BY total_emprestimos DESC
LIMIT 5;
```

## Conceitos SQL Demonstrados

- Modelagem de dados relacional
- Normalização de banco de dados
- Chaves primárias e estrangeiras
- Integridade referencial
- Índices para performance
- Constraints e validações
- Joins e relacionamentos
- Agregações e agrupamentos
- Subconsultas
- Views
- Funções de data e texto
- Operadores lógicos e comparação

## Possíveis Melhorias

- [ ] Adicionar triggers para controle automático de estoque
- [ ] Implementar stored procedures para operações complexas
- [ ] Criar funções customizadas
- [ ] Adicionar tabela de histórico (audit log)
- [ ] Implementar sistema de multas por atraso
- [ ] Adicionar tabela de reservas
- [ ] Criar relatórios estatísticos mais complexos
- [ ] Implementar full-text search

## Licença

Este projeto é de código aberto e está disponível para fins educacionais.

## Contato

Josiel Lemos Santos
- Email: josiel.lsantos@outlook.com
- GitHub: [@progij](https://github.com/progij)
