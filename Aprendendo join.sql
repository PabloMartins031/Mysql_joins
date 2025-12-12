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

INSERT INTO clientes (nome) VALUES
('Ana'),
('Bruno'),
('Carlos'),
('Daniela');

INSERT INTO pedidos (cliente_id, produto) VALUES
(1, 'Teclado'),
(1, 'Mouse'),
(2, 'Monitor'),
(3, 'Notebook');


#Retorna apenas os clientes que realmente têm pedidos, mostrando somente os registros que possuem relação entre as tabelas.
select c.nome,p.produto
from pedidos p
inner join clientes c 
on p.cliente_id = c.id_cliente;

#Retorna todos os pedidos, mesmo aqueles que não possuem cliente correspondente;
#quando não há cliente, os dados aparecem como NULL.
SELECT p.produto, c.nome
FROM pedidos p
LEFT JOIN clientes c
ON p.cliente_id = c.id_cliente;


#Retorna todos os clientes, mesmo que eles não tenham feito nenhum pedido;
#quando não existe pedido, os dados do produto aparecem como NULL.
select c.nome,p.produto
from pedidos p 
right join clientes c 
on p.cliente_id = c.id_cliente;








