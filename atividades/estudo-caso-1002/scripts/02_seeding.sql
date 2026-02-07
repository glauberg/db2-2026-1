-- ═══════════════════════════════════════════════════════════════════
-- SCRIPT DE SEEDING - VOLUME REALISTA PARA TESTES DE PERFORMANCE
-- Volume Total: 100.000 itens de pedido
-- Tempo estimado de execução: 10-30 segundos
-- ═══════════════════════════════════════════════════════════════════

DO $$
BEGIN
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 1: LIMPEZA COMPLETA
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '🧹 Limpando base de dados...';
    
    TRUNCATE TABLE itens_pedido, pedidos, produtos, fornecedores, clientes 
    RESTART IDENTITY CASCADE;
    
    RAISE NOTICE '✅ Limpeza concluída!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 2: GERANDO 5.000 CLIENTES
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '👥 Gerando 5.000 clientes...';
    
    INSERT INTO clientes (nome, email, cpf, cidade, criado_em)
    SELECT 
        'Cliente ' || i,
        'cliente' || i || '@ztech.com',
        -- Gera CPF fictício de 11 dígitos
        lpad((floor(random() * 99999999999 + 1))::text, 11, '0'),
        -- Distribui entre 4 cidades
        (ARRAY['João Pessoa', 'Campina Grande', 'Guarabira', 'Natal'])[floor(random() * 4 + 1)],
        -- Data aleatória nos últimos 2 anos
        NOW() - (random() * interval '730 days')
    FROM generate_series(1, 5000) s(i);
    
    RAISE NOTICE '✅ 5.000 clientes criados!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 3: GERANDO 100 FORNECEDORES
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '🏭 Gerando 100 fornecedores...';
    
    INSERT INTO fornecedores (nome, cidade)
    SELECT 
        'Fornecedor ' || i, 
        (ARRAY['João Pessoa', 'Campina Grande', 'Guarabira', 'Natal'])[floor(random() * 4 + 1)]
    FROM generate_series(1, 100) s(i);
    
    RAISE NOTICE '✅ 100 fornecedores criados!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 4: GERANDO 500 PRODUTOS
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '📦 Gerando 500 produtos...';
    
    INSERT INTO produtos (nome, categoria, preco, id_fornecedor)
    SELECT 
        'Produto ' || i, 
        -- Distribui entre 3 categorias (foco em Eletrônicos para os testes)
        (ARRAY['Eletrônicos', 'Móveis', 'Alimentos'])[floor(random() * 3 + 1)],
        -- Preços entre R$ 50 e R$ 5.050
        (random() * 5000 + 50)::numeric(10,2),
        -- Vincula a fornecedor aleatório
        (random() * 99 + 1)::int
    FROM generate_series(1, 500) s(i);
    
    RAISE NOTICE '✅ 500 produtos criados!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 5: GERANDO 25.000 PEDIDOS
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '🛒 Gerando 25.000 pedidos...';
    
    INSERT INTO pedidos (id_cliente, data_pedido)
    SELECT 
        -- Clientes aleatórios (1 a 5000)
        (random() * 4999 + 1)::int, 
        -- Pedidos concentrados em janeiro/2026
        '2026-01-01'::timestamp + random() * (interval '30 days')
    FROM generate_series(1, 25000) s(i);
    
    RAISE NOTICE '✅ 25.000 pedidos criados!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 6: GERANDO 100.000 ITENS DE PEDIDO
    -- ⚠️ ESTA É A PARTE MAIS DEMORADA (10-20 segundos)
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '📋 Gerando 100.000 itens de pedido... (pode demorar ~15s)';
    
    INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, valor_unitario)
    SELECT 
        -- Pedido aleatório (1 a 25000)
        (random() * 24999 + 1)::int,
        -- Produto aleatório (1 a 500)
        (random() * 499 + 1)::int,
        -- Quantidade entre 1 e 6 unidades
        (random() * 5 + 1)::int,
        -- Busca preço do produto (subconsulta otimizada)
        (SELECT preco FROM produtos WHERE id = (random() * 499 + 1)::int LIMIT 1)
    FROM generate_series(1, 100000) s(i);
    
    RAISE NOTICE '✅ 100.000 itens de pedido criados!';
    
    -- ═══════════════════════════════════════════════════════════════
    -- ETAPA 7: ESTATÍSTICAS FINAIS
    -- ═══════════════════════════════════════════════════════════════
    
    RAISE NOTICE '';
    RAISE NOTICE '═══════════════════════════════════════════════════════════';
    RAISE NOTICE '🎉 SEEDING CONCLUÍDO COM SUCESSO!';
    RAISE NOTICE '═══════════════════════════════════════════════════════════';
    RAISE NOTICE '';
    RAISE NOTICE '📊 ESTATÍSTICAS DA BASE:';
    RAISE NOTICE '   ├─ Clientes:        5.000';
    RAISE NOTICE '   ├─ Fornecedores:    100';
    RAISE NOTICE '   ├─ Produtos:        500';
    RAISE NOTICE '   ├─ Pedidos:         25.000';
    RAISE NOTICE '   └─ Itens Pedido:    100.000';
    RAISE NOTICE '';
    RAISE NOTICE '🎯 Base pronta para testes de performance!';
    RAISE NOTICE '═══════════════════════════════════════════════════════════';
    
END $$;

-- ═══════════════════════════════════════════════════════════════════
-- VALIDAÇÃO DOS DADOS INSERIDOS
-- ═══════════════════════════════════════════════════════════════════

SELECT 
    '📊 RESUMO DA BASE DE DADOS' AS titulo,
    '' AS separador;

SELECT 
    'Clientes' AS tabela,
    COUNT(*) AS total_registros,
    COUNT(DISTINCT cidade) AS cidades_distintas
FROM clientes

UNION ALL

SELECT 
    'Fornecedores' AS tabela,
    COUNT(*) AS total_registros,
    COUNT(DISTINCT cidade) AS cidades_distintas
FROM fornecedores

UNION ALL

SELECT 
    'Produtos' AS tabela,
    COUNT(*) AS total_registros,
    COUNT(DISTINCT categoria) AS categorias_distintas
FROM produtos

UNION ALL

SELECT 
    'Produtos Eletrônicos' AS tabela,
    COUNT(*) AS total_registros,
    NULL AS categorias_distintas
FROM produtos
WHERE categoria = 'Eletrônicos'

UNION ALL

SELECT 
    'Pedidos' AS tabela,
    COUNT(*) AS total_registros,
    NULL AS categorias_distintas
FROM pedidos

UNION ALL

SELECT 
    'Itens de Pedido' AS tabela,
    COUNT(*) AS total_registros,
    NULL AS categorias_distintas
FROM itens_pedido;

-- ═══════════════════════════════════════════════════════════════════
-- ANÁLISE ADICIONAL: DISTRIBUIÇÃO DE DADOS
-- ═══════════════════════════════════════════════════════════════════

SELECT 
    '📍 DISTRIBUIÇÃO POR CIDADE' AS analise,
    '' AS separador;

SELECT 
    cidade,
    COUNT(*) AS total_clientes,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM clientes), 2) AS percentual
FROM clientes
GROUP BY cidade
ORDER BY total_clientes DESC;

SELECT 
    '📦 DISTRIBUIÇÃO POR CATEGORIA' AS analise,
    '' AS separador;

SELECT 
    categoria,
    COUNT(*) AS total_produtos,
    ROUND(AVG(preco), 2) AS preco_medio,
    MIN(preco) AS preco_minimo,
    MAX(preco) AS preco_maximo
FROM produtos
GROUP BY categoria
ORDER BY total_produtos DESC;