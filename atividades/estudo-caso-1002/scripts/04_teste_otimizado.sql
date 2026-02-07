-- ═══════════════════════════════════════════════════════════
-- TESTE 2: VERSÃO OTIMIZADA
-- Execute este bloco completo
-- ═══════════════════════════════════════════════════════════

EXPLAIN ANALYZE
WITH media_eletronicos AS (
    SELECT AVG(preco) AS preco_medio
    FROM produtos
    WHERE categoria = 'Eletrônicos'
)
SELECT DISTINCT
    c.nome AS cliente,
    p.nome AS produto,
    p.preco,
    ROUND(m.preco_medio, 2) AS media_categoria,
    c.cidade AS cidade_cliente,
    f.cidade AS cidade_fornecedor
FROM clientes c
INNER JOIN pedidos ped ON c.id = ped.id_cliente
INNER JOIN itens_pedido i ON ped.id = i.id_pedido
INNER JOIN produtos p ON i.id_produto = p.id
INNER JOIN fornecedores f ON p.id_fornecedor = f.id
CROSS JOIN media_eletronicos m
WHERE p.categoria = 'Eletrônicos'
  AND p.preco > m.preco_medio
  AND c.cidade = f.cidade
ORDER BY c.nome, p.preco DESC;