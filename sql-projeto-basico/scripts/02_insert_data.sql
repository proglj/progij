-- ============================================
-- PROJETO: Sistema de Gerenciamento de Biblioteca
-- ARQUIVO: 02_insert_data.sql
-- DESCRIÇÃO: Script para inserção de dados de exemplo
-- AUTOR: Josiel Lemos Santos
-- DATA: 2026-01-02
-- ============================================

-- ============================================
-- INSERÇÃO DE CATEGORIAS
-- ============================================
INSERT INTO categorias (nome, descricao) VALUES
    ('Ficção Científica', 'Livros de ficção científica e futurismo'),
    ('Romance', 'Livros de romance e relacionamentos'),
    ('Tecnologia', 'Livros sobre programação, computação e tecnologia'),
    ('História', 'Livros históricos e biografias'),
    ('Autoajuda', 'Livros de desenvolvimento pessoal'),
    ('Fantasia', 'Livros de fantasia e mundos imaginários'),
    ('Negócios', 'Livros sobre gestão e empreendedorismo'),
    ('Ciência', 'Livros científicos e divulgação científica');

-- ============================================
-- INSERÇÃO DE AUTORES
-- ============================================
INSERT INTO autores (nome, nacionalidade, data_nascimento, biografia) VALUES
    ('Isaac Asimov', 'Russo-Americano', '1920-01-02', 'Escritor e bioquímico, conhecido por suas obras de ficção científica'),
    ('J.R.R. Tolkien', 'Britânico', '1892-01-03', 'Autor de O Senhor dos Anéis e pioneiro da fantasia moderna'),
    ('Robert C. Martin', 'Americano', '1952-12-05', 'Engenheiro de software e autor, conhecido como Uncle Bob'),
    ('Yuval Noah Harari', 'Israelense', '1976-02-24', 'Historiador e autor de Sapiens'),
    ('Dale Carnegie', 'Americano', '1888-11-24', 'Escritor e palestrante sobre desenvolvimento pessoal'),
    ('George Orwell', 'Britânico', '1903-06-25', 'Autor de 1984 e A Revolução dos Bichos'),
    ('Martin Fowler', 'Britânico', '1963-12-18', 'Autor e consultor de engenharia de software'),
    ('Carl Sagan', 'Americano', '1934-11-09', 'Astrônomo e divulgador científico');

-- ============================================
-- INSERÇÃO DE LIVROS
-- ============================================
INSERT INTO livros (titulo, isbn, id_autor, id_categoria, ano_publicacao, editora, numero_paginas, quantidade_disponivel, localizacao) VALUES
    -- Ficção Científica
    ('Fundação', '9788576570646', 1, 1, 1951, 'Aleph', 288, 3, 'A1-001'),
    ('Eu, Robô', '9788576571117', 1, 1, 1950, 'Aleph', 320, 2, 'A1-002'),
    ('1984', '9788535914849', 6, 1, 1949, 'Companhia das Letras', 416, 4, 'A1-010'),

    -- Fantasia
    ('O Senhor dos Anéis: A Sociedade do Anel', '9788533613379', 2, 6, 1954, 'Martins Fontes', 576, 5, 'B2-001'),
    ('O Hobbit', '9788595084742', 2, 6, 1937, 'HarperCollins', 336, 3, 'B2-002'),

    -- Tecnologia
    ('Código Limpo', '9788576082675', 3, 3, 2008, 'Alta Books', 425, 6, 'C3-001'),
    ('Arquitetura Limpa', '9788550804606', 3, 3, 2017, 'Alta Books', 368, 4, 'C3-002'),
    ('Refatoração', '9788575227244', 7, 3, 1999, 'Novatec', 638, 3, 'C3-003'),

    -- História
    ('Sapiens', '9788525432629', 4, 4, 2011, 'L&PM', 464, 7, 'D4-001'),
    ('Homo Deus', '9788535928082', 4, 4, 2015, 'Companhia das Letras', 448, 5, 'D4-002'),

    -- Autoajuda
    ('Como Fazer Amigos e Influenciar Pessoas', '9788504018080', 5, 5, 1936, 'Companhia Editora Nacional', 256, 4, 'E5-001'),

    -- Ciência
    ('Cosmos', '9788535930450', 8, 8, 1980, 'Companhia das Letras', 432, 2, 'F6-001');

-- ============================================
-- INSERÇÃO DE USUÁRIOS
-- ============================================
INSERT INTO usuarios (nome, email, telefone, endereco, ativo) VALUES
    ('Ana Silva', 'ana.silva@email.com', '(11) 98765-4321', 'Rua das Flores, 123 - São Paulo, SP', TRUE),
    ('Carlos Santos', 'carlos.santos@email.com', '(11) 97654-3210', 'Av. Paulista, 456 - São Paulo, SP', TRUE),
    ('Maria Oliveira', 'maria.oliveira@email.com', '(11) 96543-2109', 'Rua Augusta, 789 - São Paulo, SP', TRUE),
    ('João Souza', 'joao.souza@email.com', '(11) 95432-1098', 'Rua Consolação, 321 - São Paulo, SP', TRUE),
    ('Patricia Lima', 'patricia.lima@email.com', '(11) 94321-0987', 'Av. Faria Lima, 654 - São Paulo, SP', TRUE),
    ('Roberto Costa', 'roberto.costa@email.com', '(11) 93210-9876', 'Rua Oscar Freire, 987 - São Paulo, SP', FALSE);

-- ============================================
-- INSERÇÃO DE EMPRÉSTIMOS
-- ============================================
INSERT INTO emprestimos (id_livro, id_usuario, data_emprestimo, data_prevista_devolucao, data_devolucao, status, observacoes) VALUES
    -- Empréstimos devolvidos
    (1, 1, '2025-12-01', '2025-12-15', '2025-12-14', 'DEVOLVIDO', 'Livro devolvido em perfeito estado'),
    (3, 2, '2025-12-05', '2025-12-19', '2025-12-18', 'DEVOLVIDO', NULL),
    (6, 3, '2025-12-10', '2025-12-24', '2025-12-23', 'DEVOLVIDO', 'Cliente solicitou renovação mas devolveu antes'),

    -- Empréstimos ativos
    (4, 1, '2025-12-20', '2026-01-03', NULL, 'ATIVO', NULL),
    (7, 4, '2025-12-22', '2026-01-05', NULL, 'ATIVO', NULL),
    (9, 5, '2025-12-28', '2026-01-11', NULL, 'ATIVO', NULL),
    (12, 2, '2025-12-30', '2026-01-13', NULL, 'ATIVO', NULL),

    -- Empréstimos atrasados
    (2, 3, '2025-11-15', '2025-11-29', NULL, 'ATRASADO', 'Cliente notificado sobre atraso'),
    (8, 4, '2025-11-20', '2025-12-04', NULL, 'ATRASADO', 'Tentativa de contato realizada');

-- ============================================
-- VERIFICAÇÃO DOS DADOS INSERIDOS
-- ============================================
SELECT 'Categorias inseridas: ' || COUNT(*) FROM categorias;
SELECT 'Autores inseridos: ' || COUNT(*) FROM autores;
SELECT 'Livros inseridos: ' || COUNT(*) FROM livros;
SELECT 'Usuários inseridos: ' || COUNT(*) FROM usuarios;
SELECT 'Empréstimos inseridos: ' || COUNT(*) FROM emprestimos;
