-- ============================================
-- PROJETO: Sistema de Gerenciamento de Biblioteca
-- ARQUIVO: 03_queries.sql
-- DESCRIÇÃO: Consultas SQL de exemplo
-- AUTOR: Josiel Lemos Santos
-- DATA: 2026-01-02
-- ============================================

-- ============================================
-- CONSULTAS BÁSICAS (SELECT)
-- ============================================

-- 1. Listar todos os livros
SELECT * FROM livros;

-- 2. Listar todos os usuários ativos
SELECT nome, email, telefone
FROM usuarios
WHERE ativo = TRUE;

-- 3. Buscar livros por título (usando LIKE)
SELECT titulo, editora, ano_publicacao
FROM livros
WHERE titulo LIKE '%Senhor%';

-- ============================================
-- CONSULTAS COM JOINS
-- ============================================

-- 4. Listar livros com nome do autor e categoria
SELECT
    l.titulo,
    a.nome AS autor,
    c.nome AS categoria,
    l.ano_publicacao,
    l.quantidade_disponivel
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
INNER JOIN categorias c ON l.id_categoria = c.id_categoria
ORDER BY l.titulo;

-- 5. Listar empréstimos com informações completas
SELECT
    e.id_emprestimo,
    u.nome AS usuario,
    l.titulo AS livro,
    e.data_emprestimo,
    e.data_prevista_devolucao,
    e.status
FROM emprestimos e
INNER JOIN usuarios u ON e.id_usuario = u.id_usuario
INNER JOIN livros l ON e.id_livro = l.id_livro
ORDER BY e.data_emprestimo DESC;

-- 6. Livros disponíveis (quantidade > 0) com autor
SELECT
    l.titulo,
    a.nome AS autor,
    l.quantidade_disponivel,
    l.localizacao
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
WHERE l.quantidade_disponivel > 0
ORDER BY l.titulo;

-- ============================================
-- CONSULTAS COM AGREGAÇÃO
-- ============================================

-- 7. Contar quantos livros existem por categoria
SELECT
    c.nome AS categoria,
    COUNT(l.id_livro) AS total_livros
FROM categorias c
LEFT JOIN livros l ON c.id_categoria = l.id_categoria
GROUP BY c.id_categoria, c.nome
ORDER BY total_livros DESC;

-- 8. Contar livros por autor
SELECT
    a.nome AS autor,
    COUNT(l.id_livro) AS total_livros,
    SUM(l.quantidade_disponivel) AS total_exemplares
FROM autores a
LEFT JOIN livros l ON a.id_autor = l.id_autor
GROUP BY a.id_autor, a.nome
ORDER BY total_livros DESC;

-- 9. Total de empréstimos por usuário
SELECT
    u.nome AS usuario,
    COUNT(e.id_emprestimo) AS total_emprestimos,
    SUM(CASE WHEN e.status = 'ATIVO' THEN 1 ELSE 0 END) AS emprestimos_ativos,
    SUM(CASE WHEN e.status = 'DEVOLVIDO' THEN 1 ELSE 0 END) AS emprestimos_devolvidos,
    SUM(CASE WHEN e.status = 'ATRASADO' THEN 1 ELSE 0 END) AS emprestimos_atrasados
FROM usuarios u
LEFT JOIN emprestimos e ON u.id_usuario = e.id_usuario
GROUP BY u.id_usuario, u.nome
ORDER BY total_emprestimos DESC;

-- ============================================
-- CONSULTAS COM SUBCONSULTAS
-- ============================================

-- 10. Livros mais populares (mais emprestados)
SELECT
    l.titulo,
    a.nome AS autor,
    (SELECT COUNT(*)
     FROM emprestimos e
     WHERE e.id_livro = l.id_livro) AS total_emprestimos
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
ORDER BY total_emprestimos DESC
LIMIT 5;

-- 11. Usuários com empréstimos atrasados
SELECT DISTINCT
    u.nome,
    u.email,
    u.telefone
FROM usuarios u
WHERE u.id_usuario IN (
    SELECT id_usuario
    FROM emprestimos
    WHERE status = 'ATRASADO'
);

-- ============================================
-- CONSULTAS COM FUNÇÕES DE DATA
-- ============================================

-- 12. Empréstimos que vencem nos próximos 7 dias
SELECT
    u.nome AS usuario,
    l.titulo AS livro,
    e.data_prevista_devolucao,
    e.data_prevista_devolucao - CURRENT_DATE AS dias_restantes
FROM emprestimos e
INNER JOIN usuarios u ON e.id_usuario = u.id_usuario
INNER JOIN livros l ON e.id_livro = l.id_livro
WHERE e.status = 'ATIVO'
  AND e.data_prevista_devolucao BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '7 days'
ORDER BY e.data_prevista_devolucao;

-- 13. Tempo médio de empréstimo (livros devolvidos)
SELECT
    AVG(data_devolucao - data_emprestimo) AS tempo_medio_dias
FROM emprestimos
WHERE status = 'DEVOLVIDO';

-- ============================================
-- CONSULTAS COM HAVING
-- ============================================

-- 14. Categorias com mais de 2 livros
SELECT
    c.nome AS categoria,
    COUNT(l.id_livro) AS total_livros
FROM categorias c
INNER JOIN livros l ON c.id_categoria = l.id_categoria
GROUP BY c.id_categoria, c.nome
HAVING COUNT(l.id_livro) > 2
ORDER BY total_livros DESC;

-- ============================================
-- CONSULTAS ÚTEIS PARA GESTÃO
-- ============================================

-- 15. Relatório de livros mais antigos
SELECT
    l.titulo,
    a.nome AS autor,
    l.ano_publicacao,
    EXTRACT(YEAR FROM CURRENT_DATE) - l.ano_publicacao AS idade_anos
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
ORDER BY l.ano_publicacao
LIMIT 10;

-- 16. Livros sem estoque disponível
SELECT
    l.titulo,
    a.nome AS autor,
    c.nome AS categoria,
    (SELECT COUNT(*)
     FROM emprestimos e
     WHERE e.id_livro = l.id_livro
       AND e.status = 'ATIVO') AS emprestimos_ativos
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
INNER JOIN categorias c ON l.id_categoria = c.id_categoria
WHERE l.quantidade_disponivel = 0;

-- 17. Ranking de autores mais populares
SELECT
    a.nome AS autor,
    COUNT(DISTINCT l.id_livro) AS total_livros,
    COUNT(e.id_emprestimo) AS total_emprestimos
FROM autores a
LEFT JOIN livros l ON a.id_autor = l.id_autor
LEFT JOIN emprestimos e ON l.id_livro = e.id_livro
GROUP BY a.id_autor, a.nome
ORDER BY total_emprestimos DESC, total_livros DESC;

-- ============================================
-- CONSULTAS COM UNION
-- ============================================

-- 18. Lista combinada de eventos (empréstimos e devoluções)
SELECT
    'Empréstimo' AS tipo_evento,
    u.nome AS usuario,
    l.titulo AS livro,
    e.data_emprestimo AS data
FROM emprestimos e
INNER JOIN usuarios u ON e.id_usuario = u.id_usuario
INNER JOIN livros l ON e.id_livro = l.id_livro

UNION ALL

SELECT
    'Devolução' AS tipo_evento,
    u.nome AS usuario,
    l.titulo AS livro,
    e.data_devolucao AS data
FROM emprestimos e
INNER JOIN usuarios u ON e.id_usuario = u.id_usuario
INNER JOIN livros l ON e.id_livro = l.id_livro
WHERE e.data_devolucao IS NOT NULL

ORDER BY data DESC;

-- ============================================
-- VIEWS ÚTEIS
-- ============================================

-- 19. Criar view de livros disponíveis
CREATE OR REPLACE VIEW vw_livros_disponiveis AS
SELECT
    l.id_livro,
    l.titulo,
    a.nome AS autor,
    c.nome AS categoria,
    l.ano_publicacao,
    l.quantidade_disponivel,
    l.localizacao
FROM livros l
INNER JOIN autores a ON l.id_autor = a.id_autor
INNER JOIN categorias c ON l.id_categoria = c.id_categoria
WHERE l.quantidade_disponivel > 0;

-- 20. Criar view de empréstimos ativos com detalhes
CREATE OR REPLACE VIEW vw_emprestimos_ativos AS
SELECT
    e.id_emprestimo,
    u.nome AS usuario,
    u.email,
    u.telefone,
    l.titulo AS livro,
    a.nome AS autor,
    e.data_emprestimo,
    e.data_prevista_devolucao,
    CURRENT_DATE - e.data_prevista_devolucao AS dias_atraso
FROM emprestimos e
INNER JOIN usuarios u ON e.id_usuario = u.id_usuario
INNER JOIN livros l ON e.id_livro = l.id_livro
INNER JOIN autores a ON l.id_autor = a.id_autor
WHERE e.status IN ('ATIVO', 'ATRASADO');

-- Usar as views criadas
SELECT * FROM vw_livros_disponiveis;
SELECT * FROM vw_emprestimos_ativos WHERE dias_atraso > 0;
