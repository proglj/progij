# Guia de Execução - Sistema de Gerenciamento de Biblioteca

Este guia fornece instruções detalhadas para executar o projeto SQL de Gerenciamento de Biblioteca.

## Índice
1. [Instalação do Banco de Dados](#instalação-do-banco-de-dados)
2. [Configuração Inicial](#configuração-inicial)
3. [Execução dos Scripts](#execução-dos-scripts)
4. [Validação](#validação)
5. [Problemas Comuns](#problemas-comuns)

## Instalação do Banco de Dados

### PostgreSQL (Recomendado)

#### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql
```

#### macOS
```bash
brew install postgresql
brew services start postgresql
```

#### Windows
1. Baixe o instalador em: https://www.postgresql.org/download/windows/
2. Execute o instalador
3. Siga as instruções do wizard
4. Anote a senha do usuário postgres

### MySQL (Alternativa)

#### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install mysql-server
sudo systemctl start mysql
sudo mysql_secure_installation
```

#### macOS
```bash
brew install mysql
brew services start mysql
```

## Configuração Inicial

### PostgreSQL

#### 1. Criar um banco de dados
```bash
# Conectar como usuário postgres
sudo -u postgres psql

# Ou no Windows/Mac
psql -U postgres
```

#### 2. Executar comandos de criação
```sql
-- Criar banco de dados
CREATE DATABASE biblioteca;

-- Criar usuário (opcional)
CREATE USER bibliotecario WITH PASSWORD 'senha_segura';

-- Conceder permissões
GRANT ALL PRIVILEGES ON DATABASE biblioteca TO bibliotecario;

-- Conectar ao banco
\c biblioteca

-- Conceder permissões no schema public
GRANT ALL ON SCHEMA public TO bibliotecario;

-- Sair
\q
```

### MySQL

#### 1. Criar banco de dados
```bash
# Conectar ao MySQL
mysql -u root -p
```

#### 2. Executar comandos
```sql
-- Criar banco de dados
CREATE DATABASE biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Criar usuário (opcional)
CREATE USER 'bibliotecario'@'localhost' IDENTIFIED BY 'senha_segura';

-- Conceder permissões
GRANT ALL PRIVILEGES ON biblioteca.* TO 'bibliotecario'@'localhost';
FLUSH PRIVILEGES;

-- Usar o banco
USE biblioteca;

-- Sair
EXIT;
```

## Execução dos Scripts

### Método 1: Linha de Comando (PostgreSQL)

```bash
# Navegar até o diretório do projeto
cd sql-projeto-basico

# Executar os scripts em ordem
psql -U postgres -d biblioteca -f scripts/01_create_tables.sql
psql -U postgres -d biblioteca -f scripts/02_insert_data.sql
psql -U postgres -d biblioteca -f scripts/03_queries.sql
```

### Método 2: Dentro do psql (PostgreSQL)

```bash
# Conectar ao banco
psql -U postgres -d biblioteca

# Executar scripts
\i scripts/01_create_tables.sql
\i scripts/02_insert_data.sql
\i scripts/03_queries.sql
```

### Método 3: Linha de Comando (MySQL)

```bash
# Navegar até o diretório do projeto
cd sql-projeto-basico

# Executar os scripts em ordem
mysql -u root -p biblioteca < scripts/01_create_tables.sql
mysql -u root -p biblioteca < scripts/02_insert_data.sql
mysql -u root -p biblioteca < scripts/03_queries.sql
```

### Método 4: Usando GUI

#### pgAdmin (PostgreSQL)
1. Abra o pgAdmin
2. Conecte ao servidor
3. Clique com botão direito no banco "biblioteca"
4. Selecione "Query Tool"
5. Abra cada script usando File > Open
6. Execute com F5 ou clique no botão "Execute"

#### MySQL Workbench
1. Abra o MySQL Workbench
2. Conecte à sua instância MySQL
3. Selecione o schema "biblioteca"
4. Abra cada arquivo SQL
5. Execute com Ctrl+Shift+Enter

#### DBeaver (Universal)
1. Abra o DBeaver
2. Crie uma conexão com seu banco
3. Navegue até o banco "biblioteca"
4. Abra cada script SQL
5. Execute com Ctrl+Enter (cursor) ou Ctrl+Alt+X (todo script)

## Validação

### Verificar se as tabelas foram criadas

**PostgreSQL:**
```sql
-- Listar todas as tabelas
\dt

-- Ou usando SQL
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
```

**MySQL:**
```sql
SHOW TABLES;
```

### Verificar dados inseridos

```sql
-- Contar registros em cada tabela
SELECT 'Categorias' AS tabela, COUNT(*) AS total FROM categorias
UNION ALL
SELECT 'Autores', COUNT(*) FROM autores
UNION ALL
SELECT 'Livros', COUNT(*) FROM livros
UNION ALL
SELECT 'Usuários', COUNT(*) FROM usuarios
UNION ALL
SELECT 'Empréstimos', COUNT(*) FROM emprestimos;
```

Resultado esperado:
```
   tabela    | total
-------------+-------
Categorias   |     8
Autores      |     8
Livros       |    12
Usuários     |     6
Empréstimos  |     9
```

### Testar uma consulta simples

```sql
-- Listar todos os livros com autores
SELECT l.titulo, a.nome AS autor
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
LIMIT 5;
```

## Problemas Comuns

### Erro: "permission denied"

**Solução PostgreSQL:**
```sql
-- Conectar como postgres
ALTER DATABASE biblioteca OWNER TO seu_usuario;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO seu_usuario;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO seu_usuario;
```

### Erro: "relation already exists"

**Solução:**
As tabelas já existem. O script inclui `DROP TABLE IF EXISTS`. Execute novamente ou delete manualmente:

```sql
DROP TABLE IF EXISTS emprestimos CASCADE;
DROP TABLE IF EXISTS livros CASCADE;
DROP TABLE IF EXISTS autores CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;
```

### Erro: "syntax error" no MySQL

**Solução:**
Alguns comandos são específicos do PostgreSQL. Ajustes necessários:

1. Substituir `SERIAL` por `INT AUTO_INCREMENT`
2. Substituir `TEXT` por `VARCHAR(5000)` se necessário
3. Ajustar funções de data conforme necessário

### Encoding/Charset incorreto

**PostgreSQL:**
```sql
-- Verificar encoding
\l biblioteca

-- Recriar com UTF8 se necessário
DROP DATABASE biblioteca;
CREATE DATABASE biblioteca WITH ENCODING 'UTF8';
```

**MySQL:**
```sql
-- Verificar charset
SHOW CREATE DATABASE biblioteca;

-- Alterar se necessário
ALTER DATABASE biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

## Comandos Úteis

### PostgreSQL

```sql
-- Listar bancos de dados
\l

-- Conectar a um banco
\c nome_banco

-- Listar tabelas
\dt

-- Descrever estrutura de uma tabela
\d nome_tabela

-- Listar usuários
\du

-- Ver comandos SQL executados
\s

-- Sair
\q
```

### MySQL

```sql
-- Listar bancos de dados
SHOW DATABASES;

-- Selecionar banco
USE nome_banco;

-- Listar tabelas
SHOW TABLES;

-- Descrever estrutura
DESCRIBE nome_tabela;
-- ou
SHOW CREATE TABLE nome_tabela;

-- Listar usuários
SELECT User, Host FROM mysql.user;

-- Sair
EXIT;
```

## Dicas de Performance

1. **Use EXPLAIN** para analisar queries:
```sql
EXPLAIN SELECT * FROM livros WHERE titulo LIKE '%SQL%';
```

2. **Verifique os índices criados**:
```sql
-- PostgreSQL
\di

-- MySQL
SHOW INDEX FROM livros;
```

3. **Monitore queries lentas** (PostgreSQL):
```sql
SELECT * FROM pg_stat_statements
ORDER BY total_time DESC
LIMIT 10;
```

## Próximos Passos

1. Explore as consultas em `03_queries.sql`
2. Tente criar suas próprias consultas
3. Modifique os dados e veja o impacto
4. Experimente criar novos relatórios
5. Adicione suas próprias melhorias

## Suporte

Para problemas ou dúvidas:
- Email: josiel.lsantos@outlook.com
- Consulte a documentação oficial do PostgreSQL: https://www.postgresql.org/docs/
- Consulte a documentação oficial do MySQL: https://dev.mysql.com/doc/
