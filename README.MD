# 📚 PROJETO: IMPLEMENTAÇÃO SQL - GESTÃO DE ACERVO E EMPRÉSTIMOS PARA LIVRARIA/BIBLIOTECA

## Contexto do Projeto

Este repositório contém os scripts SQL que implementam o Modelo Lógico (DER) de um sistema de gestão de acervo para uma biblioteca.

O modelo foi desenvolvido e revisado em conformidade com as **Formas Normais (3FN)**, garantindo a atomicidade dos dados, a eliminação de redundâncias e a correta **Integridade Referencial** entre as entidades.

## 🛠️ Entidades e Relacionamentos Chave

O banco de dados é composto por 5 tabelas (entidades), incluindo a resolução do relacionamento Muitos para Muitos (N:M):

| Entidade | Chave Primária (PK) | Relacionamento Principal |
| :--- | :--- | :--- |
| **LIVRO** | ISBN | 1:N com EMPRÉSTIMO; N:M com AUTOR |
| **AUTOR** | ID_Autor | N:M com LIVRO |
| **LEITOR** | CPF | 1:N com EMPRÉSTIMO |
| **EMPRÉSTIMO** | ID_Emprestimo | Tabela de Transação (FKs para LIVRO e LEITOR) |
| **LIVRO_AUTOR** | (ISBN, ID_Autor) - **PK Composta** | Resolve a autoria (N:M) |

## ⚙️ Tecnologias Utilizadas
* **SGBD:** MySQL Server (utilizado na implementação)
* **Linguagens:** SQL (DDL - Definição de Dados e DML - Manipulação de Dados)
* **Ferramenta:** MySQL Workbench (utilizado para execução e testes)

## 🚀 Instruções de Execução (Ordem dos Scripts)

Para recriar o banco de dados e as operações de teste, execute os seguintes arquivos **sequencialmente** em um ambiente MySQL/MariaDB:

### 1. `01_DDL_Create_Tables.sql`
* **Função:** Cria o banco de dados (`Livraria_Projeto`) e as 5 tabelas com todas as restrições (`PRIMARY KEY`, `NOT NULL`, `FOREIGN KEY`).

### 2. `02_DML_Insert_Data.sql` (Entregável 1)
* **Função:** **Popula** as tabelas principais (`AUTOR`, `LEITOR`, `LIVRO`, `LIVRO_AUTOR`, `EMPRESTIMO`) com dados de teste coerentes com o cenário.

### 3. `03_DML_Select_Queries.sql` (Entregável 2)
* **Função:** **Testa a consulta de dados**, incluindo:
    * Uso de `JOIN` para unir 3 tabelas (N:M).
    * Uso de `WHERE` e `IS NULL` (empréstimos abertos).
    * Uso de `GROUP BY`, `COUNT`, `ORDER BY` e `LIMIT`.

### 4. `04_DML_Update_Delete.sql` (Entregável 3)
* **Função:** **Testa a manipulação e a integridade**, incluindo:
    * 3 comandos `UPDATE` (ex: registrando devolução e corrigindo preço).
    * 3 comandos `DELETE` (testando a remoção de registros em tabelas dependentes e associativas).

---