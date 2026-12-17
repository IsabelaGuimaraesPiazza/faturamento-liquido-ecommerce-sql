SELECT V.nome_vendedor,
SUM(P.valor_bruto - COALESCE(P.desconto ,0)) AS valor_total,
CASE WHEN
SUM(P.valor_bruto - COALESCE(P.desconto, 0)) >= 2000 THEN 'Meta batida'
ELSE 'Meta nao batida'
 END AS status_meta
FROM VENDEDORES_ECOM V
INNER JOIN PEDIDOS_ECOM P
ON V.id_vendedor = P.id_vendedor
WHERE P.status_pedido = 'Concluído'
GROUP BY nome_vendedor
ORDER BY valor_total DESC;
