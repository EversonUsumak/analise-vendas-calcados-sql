USE calcados;

INSERT INTO cliente (nome_cliente, cpf, telefone, email, endereco) VALUES
('João Silva', '11111111111', '11999999999', 'joao@gmail.com', 'São Paulo'),
('Maria Souza', '22222222222', '21988888888', 'maria@gmail.com', 'Rio de Janeiro'),
('Carlos Lima', '33333333333', '31977777777', 'carlos@gmail.com', 'Belo Horizonte'),
('Ana Costa', '44444444444', '41966666666', 'ana@gmail.com', 'Curitiba'),
('Pedro Santos', '55555555555', '51955555555', 'pedro@gmail.com', 'Porto Alegre');

SELECT * FROM cliente;

INSERT INTO produto (nome_produto, categoria, marca, preco_produto) VALUES
('Tênis Air Max', 'Tênis', 'Nike', 499.90),
('Tênis Ultraboost', 'Tênis', 'Adidas', 599.90),
('Sandália Confort', 'Sandália', 'Havaianas', 79.90),
('Bota Couro', 'Bota', 'Timberland', 699.90),
('Chinelo Slide', 'Chinelo', 'Nike', 129.90),
('Tênis Casual', 'Tênis', 'Puma', 299.90);

SELECT * FROM produto;

INSERT INTO pedido (data_pedido, id_cliente) VALUES
('2024-01-10', 1),
('2024-01-15', 2),
('2024-02-05', 1),
('2024-02-20', 3),
('2024-03-01', 4),
('2024-03-10', 5);

SELECT * FROM pedido;

INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 499.90),
(1, 3, 2, 79.90),
(2, 2, 1, 599.90),
(3, 6, 1, 299.90),
(3, 5, 1, 129.90),
(4, 4, 1, 699.90),
(5, 3, 3, 79.90),
(6, 1, 1, 499.90),
(6, 2, 1, 599.90);

SELECT * FROM item_pedido;