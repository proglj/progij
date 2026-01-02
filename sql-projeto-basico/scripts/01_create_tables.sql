-- ============================================
-- PROJETO: Sistema de Gerenciamento de Biblioteca
-- ARQUIVO: 01_create_tables.sql
-- DESCRIÇÃO: Script para criação das tabelas
-- AUTOR: Josiel Lemos Santos
-- DATA: 2026-01-02
-- ============================================

-- Remover tabelas se já existirem (para recriar)
DROP TABLE IF EXISTS emprestimos CASCADE;
DROP TABLE IF EXISTS livros CASCADE;
DROP TABLE IF EXISTS autores CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

-- ============================================
-- TABELA: categorias
-- DESCRIÇÃO: Armazena as categorias dos livros
-- ============================================
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TABELA: autores
-- DESCRIÇÃO: Armazena informações dos autores
-- ============================================
CREATE TABLE autores (
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    nacionalidade VARCHAR(100),
    data_nascimento DATE,
    biografia TEXT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TABELA: livros
-- DESCRIÇÃO: Armazena informações dos livros
-- ============================================
CREATE TABLE livros (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(300) NOT NULL,
    isbn VARCHAR(13) UNIQUE,
    id_autor INTEGER NOT NULL,
    id_categoria INTEGER NOT NULL,
    ano_publicacao INTEGER,
    editora VARCHAR(200),
    numero_paginas INTEGER,
    quantidade_disponivel INTEGER DEFAULT 1,
    localizacao VARCHAR(50),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_livro_autor
        FOREIGN KEY (id_autor) REFERENCES autores(id_autor),
    CONSTRAINT fk_livro_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),
    CONSTRAINT chk_ano_publicacao
        CHECK (ano_publicacao > 1000 AND ano_publicacao <= EXTRACT(YEAR FROM CURRENT_DATE)),
    CONSTRAINT chk_quantidade
        CHECK (quantidade_disponivel >= 0)
);

-- ============================================
-- TABELA: usuarios
-- DESCRIÇÃO: Armazena informações dos usuários da biblioteca
-- ============================================
CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    endereco TEXT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE
);

-- ============================================
-- TABELA: emprestimos
-- DESCRIÇÃO: Armazena informações dos empréstimos de livros
-- ============================================
CREATE TABLE emprestimos (
    id_emprestimo SERIAL PRIMARY KEY,
    id_livro INTEGER NOT NULL,
    id_usuario INTEGER NOT NULL,
    data_emprestimo DATE NOT NULL DEFAULT CURRENT_DATE,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE,
    status VARCHAR(20) DEFAULT 'ATIVO',
    observacoes TEXT,

    CONSTRAINT fk_emprestimo_livro
        FOREIGN KEY (id_livro) REFERENCES livros(id_livro),
    CONSTRAINT fk_emprestimo_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    CONSTRAINT chk_status
        CHECK (status IN ('ATIVO', 'DEVOLVIDO', 'ATRASADO')),
    CONSTRAINT chk_datas
        CHECK (data_prevista_devolucao >= data_emprestimo)
);

-- ============================================
-- ÍNDICES para melhorar performance
-- ============================================
CREATE INDEX idx_livros_titulo ON livros(titulo);
CREATE INDEX idx_livros_autor ON livros(id_autor);
CREATE INDEX idx_livros_categoria ON livros(id_categoria);
CREATE INDEX idx_emprestimos_usuario ON emprestimos(id_usuario);
CREATE INDEX idx_emprestimos_livro ON emprestimos(id_livro);
CREATE INDEX idx_emprestimos_status ON emprestimos(status);
CREATE INDEX idx_usuarios_email ON usuarios(email);

-- ============================================
-- COMENTÁRIOS nas tabelas
-- ============================================
COMMENT ON TABLE categorias IS 'Categorias dos livros da biblioteca';
COMMENT ON TABLE autores IS 'Informações sobre os autores dos livros';
COMMENT ON TABLE livros IS 'Catálogo de livros da biblioteca';
COMMENT ON TABLE usuarios IS 'Cadastro de usuários da biblioteca';
COMMENT ON TABLE emprestimos IS 'Registro de empréstimos de livros';
