Aprendendo JOIN no MySQL

Este projeto demonstra, de forma simples e prática, como funcionam os principais tipos de JOIN no MySQL utilizando duas tabelas relacionadas: clientes e pedidos.

O objetivo é aprender como cada JOIN retorna os dados conforme o relacionamento entre as tabelas.

📂 Estrutura do Banco de Dados

O banco de dados utilizado se chama loja, contendo duas tabelas:

🟦 Tabela: clientes
Campo	Tipo	Descrição
id_cliente	INT (PK)	Identificador único do cliente
nome	VARCHAR(100)	Nome do cliente
🟩 Tabela: pedidos
Campo	Tipo	Descrição
id_pedido	INT (PK)	Identificador único do pedido
cliente_id	INT (FK)	Relaciona o pedido ao cliente
produto	VARCHAR(100)	Nome do produto comprado

A coluna cliente_id é uma Foreign Key que referencia clientes(id_cliente).

📦 Criação das Tabelas
create database loja; 
use loja;

create table clientes(
    id_cliente int primary key auto_increment,
    nome varchar(100)
);

create table pedidos(
    id_pedido int primary key auto_increment,
    cliente_id int,
    produto varchar(100),
    foreign key (cliente_id) references clientes(id_cliente)
);

🧪 Inserindo Dados para Teste
Clientes
INSERT INTO clientes (nome) VALUES
('Ana'),
('Bruno'),
('Carlos'),
('Daniela');

Pedidos
INSERT INTO pedidos (cliente_id, produto) VALUES
(1, 'Teclado'),
(1, 'Mouse'),
(2, 'Monitor'),
(3, 'Notebook');

🔍 Consultas com JOIN

A seguir estão os três principais tipos de JOIN usados no MySQL, com explicações claras.

🟦 1. INNER JOIN

Retorna apenas registros que possuem correspondência entre as tabelas.

Exemplo: somente clientes que têm pedidos.

SELECT c.nome, p.produto
FROM pedidos p
INNER JOIN clientes c 
ON p.cliente_id = c.id_cliente;

🟩 2. LEFT JOIN

Retorna todos os pedidos, mesmo os que não possuem cliente correspondente.
Quando não há cliente, os valores aparecem como NULL.

SELECT p.produto, c.nome
FROM pedidos p
LEFT JOIN clientes c
ON p.cliente_id = c.id_cliente;

🟧 3. RIGHT JOIN

Retorna todos os clientes, mesmo aqueles que não possuem pedidos.
Quando não há pedido, os valores aparecem como NULL.

SELECT c.nome, p.produto
FROM pedidos p 
RIGHT JOIN clientes c 
ON p.cliente_id = c.id_cliente;

📌 Resumo Visual
JOIN	O que retorna?
INNER JOIN	Somente clientes que possuem pedidos
LEFT JOIN	Todos os pedidos, com cliente ou não
RIGHT JOIN	Todos os clientes, com pedidos ou não
🎯 Objetivo

Este arquivo é ideal para estudo prático de JOINs e entendimento da relação entre tabelas com Primary Key e Foreign Key.
