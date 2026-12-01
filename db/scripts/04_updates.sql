-- =====================================================================
-- SIGEFS - Tópico 2.4: Updates
--
-- Executado MANUALMENTE (não roda na inicialização):
--   docker compose exec -T db psql < db/scripts/04_updates.sql
-- =====================================================================

-- 1. ESTADO
UPDATE estado SET nome = 'Estado de Goiás' WHERE sigla = 'GO';

-- 2. CIDADE
UPDATE cidade SET nome = 'Aparecida de Goiânia' WHERE id_cidade = 2;

-- 3. FRANQUIA
UPDATE franquia SET nome_fantasia = 'SIGEFS Bueno Prime' WHERE cnpj = '22222222000102';

-- 4. FUNCIONARIO
UPDATE funcionario SET salario = ROUND(salario * 1.05, 2) WHERE cargo = 'Operador de Caixa';

-- 5. ESTOQUE
UPDATE estoque SET quantidade_atual = quantidade_atual - 2 WHERE cnpj_franquia = '22222222000102' AND codigo_barras = '7891000000011';

-- 6. TELEFONE
UPDATE telefone SET numero = '62999991111' WHERE id_telefone = 3;

-- 7. CLIENTE
UPDATE cliente SET pontos_fidelidade = pontos_fidelidade + 60 WHERE cpf_cliente = '20000000001';

-- 8. RESGATE_FIDELIDADE
UPDATE resgate_fidelidade SET descricao_beneficio = 'Desconto de R$ 10,00 aplicado no cupom #1' WHERE id_resgate = 1;

-- 9. PRODUTO
UPDATE produto SET preco_venda = 28.90 WHERE codigo_barras = '7891000000011';

-- 10. FORNECEDOR
UPDATE fornecedor SET prazo_entrega_dias = 4 WHERE cnpj_fornecedor = '77777777000177';

-- 11. FORNECEDOR_PRODUTO
UPDATE fornecedor_produto SET preco_fornecimento = 3.45 WHERE cnpj_fornecedor = '77777777000177' AND codigo_barras = '7891000000035';

-- 12. VENDA
UPDATE venda SET forma_pagamento = 'PIX' WHERE numero_cupom = 4;

-- 13. ITEM_VENDA
UPDATE item_venda SET quantidade = 3 WHERE numero_cupom = 1 AND codigo_barras = '7891000000011';

-- 14. PEDIDO_COMPRA
UPDATE pedido_compra SET status = 'RECEBIDO', data_recebimento = '2026-11-30' WHERE numero_pedido = 3;

-- 15. ITEM_PEDIDO_COMPRA
UPDATE item_pedido_compra SET quantidade_solicitada = 300 WHERE numero_pedido = 3 AND codigo_barras = '7891000000059';

-- 16. TRANSFERENCIA
UPDATE transferencia SET data_transferencia = '2026-11-22 11:30:00' WHERE id_transferencia = 3;

-- 17. ITEM_TRANSFERENCIA
UPDATE item_transferencia SET quantidade_transferida = 25 WHERE id_transferencia = 3 AND codigo_barras = '7891000000035';
