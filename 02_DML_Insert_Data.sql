-- DML: INSERÇÃO DE DADOS DE TESTE (Entregável 1)

USE Livraria_Projeto;

-- 1. Inserir Autores
INSERT INTO AUTOR (Nome, Nacionalidade) VALUES ('Machado de Assis', 'Brasileira'); 
INSERT INTO AUTOR (Nome, Nacionalidade) VALUES ('Jane Austen', 'Britânica');
INSERT INTO AUTOR (Nome, Nacionalidade) VALUES ('Gabriel Garcia Marquez', 'Colombiana');

-- 2. Inserir Leitores
INSERT INTO LEITOR (CPF, Nome, Telefone) VALUES ('11122233344', 'Ana Silva', '81987654321');
INSERT INTO LEITOR (CPF, Nome, Telefone) VALUES ('55566677788', 'Pedro Rocha', '11998877665');
INSERT INTO LEITOR (CPF, Nome, Telefone) VALUES ('99900011122', 'Maria Oliveira', '21987654321');

-- 3. Inserir Livros
INSERT INTO LIVRO (ISBN, Titulo, Editora, Ano_Publicacao, Preco) VALUES ('9788535914840', 'Dom Casmurro', 'Editora A', 1899, 45.00);
INSERT INTO LIVRO (ISBN, Titulo, Editora, Ano_Publicacao, Preco) VALUES ('9788535921824', 'Orgulho e Preconceito', 'Editora B', 1813, 39.90);
INSERT INTO LIVRO (ISBN, Titulo, Editora, Ano_Publicacao, Preco) VALUES ('9788535928816', 'Cem Anos de Solidão', 'Editora C', 1967, 72.50);

-- 4. Registrar Autoria (LIVRO_AUTOR)
INSERT INTO LIVRO_AUTOR (ISBN, ID_Autor) VALUES ('9788535914840', 1); 
INSERT INTO LIVRO_AUTOR (ISBN, ID_Autor) VALUES ('9788535921824', 2);

-- 5. Registrar Empréstimos (EMPRESTIMO)
INSERT INTO EMPRESTIMO (Data_Emprestimo, Data_Devolucao_Prevista, CPF_Leitor, ISBN_Livro) 
VALUES (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 15 DAY), '11122233344', '9788535914840');
INSERT INTO EMPRESTIMO (Data_Emprestimo, Data_Devolucao_Prevista, Data_Devolucao_Real, CPF_Leitor, ISBN_Livro) 
VALUES ('2025-10-01', '2025-10-15', '2025-10-14', '55566677788', '9788535928816');