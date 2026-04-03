USE calcados;

# Faturamento total
SELECT 	SUM(quantidade * preco_unitario) AS faturamento_total
FROM item_pedido;

# Faturamento por mês 
SELECT 	MONTH(p.data_pedido) AS mes,
		SUM(ip.quantidade * ip.preco_unitario) AS faturamento_total
        
FROM pedido p
INNER JOIN item_pedido ip ON p.id_pedido = ip.id_produto
GROUP BY mes
ORDER BY mes;

# Quantidade de pedidos por mês
SELECT 	DATE_FORMAT(p.data_pedido, "%m/%Y") AS mes,
		COUNT(p.id_pedido) AS quant_pedidos

FROM pedido p
GROUP BY  mes
ORDER BY mes;


# Produto mais vendido 
SELECT 	p.nome_produto,
		p.categoria,
		p.marca,
		SUM(ip.quantidade) AS mais_vendido
        
FROM produto p
INNER JOIN item_pedido ip ON p.id_produto = ip.id_produto
GROUP BY p.id_produto, p.nome_produto
ORDER BY mais_vendido DESC
LIMIT 1;

# Os 2 produtos que geraram mais dinheiro
SELECT 	p.nome_produto,
		p.marca,
        SUM(ip.quantidade) AS quant_vendida,
		SUM(ip.quantidade * ip.preco_unitario) AS faturamento
        
FROM produto p 
INNER JOIN item_pedido ip ON p.id_produto = ip.id_produto
GROUP BY p.id_produto, p.nome_produto
ORDER BY faturamento DESC
LIMIT 2;


# Cliente que mais gastou
SELECT 
    c.nome_cliente,
    COUNT(distinct p.id_pedido) AS quant_pedido,
    SUM(ip.quantidade) AS quant_item,
    SUM(ip.quantidade * ip.preco_unitario) AS total_gasto
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente
JOIN item_pedido ip ON p.id_pedido = ip.id_pedido
GROUP BY c.id_cliente, c.nome_cliente
ORDER BY total_gasto DESC
LIMIT 1;

# Categoria mais vendida
SELECT  
    p.categoria,
    SUM(ip.quantidade) AS total_vendido
FROM produto p
JOIN item_pedido ip ON p.id_produto = ip.id_produto
GROUP BY p.categoria
HAVING total_vendido = (
    SELECT MAX(total)
    FROM (
        SELECT SUM(ip.quantidade) AS total
        FROM produto p
        JOIN item_pedido ip ON p.id_produto = ip.id_produto
        GROUP BY p.categoria
    ) t
);

 
# Marca mais vendida
SELECT 	p.marca,
		SUM(ip.quantidade) AS total_vendido
        
FROM produto p
INNER JOIN item_pedido ip ON p.id_produto = ip.id_produto
GROUP BY p.marca
HAVING total_vendido = (SELECT MAX(total)
							FROM( SELECT SUM(ip.quantidade) AS total
							FROM item_pedido ip
							INNER JOIN produto p ON ip.id_produto = p.id_produto
							GROUP BY p.marca) m
						);