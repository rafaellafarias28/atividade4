/* ATIVIDADE 4 - MANIPULAÇÃO DE DADOS (DML) */

-- 1. Retorna todos os livros da autora 'J.K. Rowling'
SELECT l.titulo
FROM livro l
JOIN autor a ON l.id_autor = a.id_autor
WHERE a.nome = 'J.K. Rowling';

-- 2. Retorna todos os livros da categoria 'Filosofia'
SELECT l.titulo
FROM livro l
JOIN categoria c ON l.id_categoria = c.id_categoria
WHERE c.nome = 'Filosofia';

-- 3. Altera o nome da categoria 'Filosofia' para 'Censurado'
UPDATE categoria
SET nome = 'Censurado'
WHERE nome = 'Filosofia';

-- 4. Deleta todos os livros da categoria 'Censurado'
DELETE FROM livro
WHERE id_categoria IN (SELECT id_categoria FROM categoria WHERE nome = 'Censurado');
