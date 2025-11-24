-- DML: MANIPULAÇÃO AVANÇADA (UPDATE e DELETE) (Entregável 3)

USE Livraria_Projeto;

-- COMANDOS UPDATE (3 comandos)
-- 1. Simular a devolução do livro de Ana Silva
UPDATE EMPRESTIMO
SET Data_Devolucao_Real = CURDATE()
WHERE CPF_Leitor = '11122233344' AND Data_Devolucao_Real IS NULL;

-- 2. Corrigir o preço de um livro específico (Usando PK ISBN - correção do erro 1175)
UPDATE LIVRO
SET Preco = 75.00
WHERE ISBN = '9788535928816'; 

-- 3. Atualizar o telefone de um leitor
UPDATE LEITOR
SET Telefone = '21987654321'
WHERE CPF = '99900011122';


-- COMANDOS DELETE (3 comandos)
-- 1. Deletar um registro de autoria (Desassociar o livro da Jane Austen)
DELETE FROM LIVRO_AUTOR
WHERE ISBN = '9788535921824' AND ID_Autor = 2; 

-- 2. Deletar um empréstimo já concluído (ID_Emprestimo = 2, o de Pedro Rocha)
DELETE FROM EMPRESTIMO
WHERE ID_Emprestimo = 2;

-- 3. Deletar a leitora Maria Oliveira (que não tem empréstimos pendentes)
DELETE FROM LEITOR
WHERE CPF = '99900011122';