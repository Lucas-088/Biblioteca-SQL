-- DML: CONSULTAS (SELECT) (Entregável 2 - 5 consultas)

USE Livraria_Projeto;

-- 1. Listar todos os livros e seus autores (Uso de JOIN para o N:M)
SELECT
    LV.Titulo, A.Nome AS Nome_Autor, A.Nacionalidade
FROM LIVRO LV
JOIN LIVRO_AUTOR LA ON LV.ISBN = LA.ISBN
JOIN AUTOR A ON LA.ID_Autor = A.ID_Autor;

-- 2. Encontrar empréstimos ABERTOS e o nome do leitor (Uso de JOIN e WHERE com IS NULL)
SELECT
    L.Nome AS Leitor, LV.Titulo, E.Data_Devolucao_Prevista
FROM EMPRESTIMO E
JOIN LEITOR L ON E.CPF_Leitor = L.CPF
JOIN LIVRO LV ON E.ISBN_Livro = LV.ISBN
WHERE E.Data_Devolucao_Real IS NULL;

-- 3. Top 3 livros mais caros, ordenados por preço (Uso de ORDER BY e LIMIT)
SELECT Titulo, Preco
FROM LIVRO
ORDER BY Preco DESC
LIMIT 3;

-- 4. Contar quantos empréstimos cada leitor já fez (Uso de GROUP BY e COUNT)
SELECT 
    L.Nome, COUNT(E.ID_Emprestimo) AS Total_Emprestimos
FROM LEITOR L
JOIN EMPRESTIMO E ON L.CPF = E.CPF_Leitor
GROUP BY L.Nome
ORDER BY Total_Emprestimos DESC;

-- 5. Consultar leitores com um telefone específico (Uso de LIKE e WHERE)
SELECT Nome, CPF
FROM LEITOR
WHERE Telefone LIKE '81%';