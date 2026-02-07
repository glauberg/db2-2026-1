-- ═══════════════════════════════════════════════════════════
-- TESTE 1: VERSÃO ORIGINAL (NÃO OTIMIZADA)
-- Execute este bloco completo
-- ═══════════════════════════════════════════════════════════

EXPLAIN ANALYZE
SELECT DISTINCT
    c.nome AS cliente,
    p.nome AS produto,
    p.preco
FROM clientes c, pedidos ped, itens_pedido i, produtos p, fornecedores f
WHERE c.id = ped.id_cliente
  AND ped.id = i.id_pedido
  AND i.id_produto = p.id
  AND p.id_fornecedor = f.id
  AND p.categoria = 'Eletrônicos'
  AND p.preco > (
      SELECT AVG(p2.preco)
      FROM produtos p2
      WHERE p2.categoria = 'Eletrônicos'
  )
  AND c.cidade = (
      SELECT f2.cidade 
      FROM fornecedores f2 
      WHERE f2.id = p.id_fornecedor
  );