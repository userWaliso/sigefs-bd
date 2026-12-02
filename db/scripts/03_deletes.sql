-- =====================================================================
-- SIGEFS - Tópico 2.3: Deletes
--
-- Executado MANUALMENTE (não roda na inicialização):
--   docker compose exec -T db psql < db/scripts/03_deletes.sql
-- Remove os registros de teste na ordem inversa das dependências.
-- =====================================================================

-- 1. RESGATE_FIDELIDADE
DELETE FROM resgate_fidelidade WHERE id_resgate = 4;

-- 2. ITEM_VENDA
DELETE FROM item_venda WHERE numero_cupom = 5 AND codigo_barras = '7891000000998';

-- 3. VENDA
DELETE FROM venda WHERE numero_cupom = 5;

-- 4. ITEM_TRANSFERENCIA
DELETE FROM item_transferencia WHERE id_transferencia = 4 AND codigo_barras = '7891000000998';

-- 5. TRANSFERENCIA
DELETE FROM transferencia WHERE id_transferencia = 4;

-- 6. ITEM_PEDIDO_COMPRA
DELETE FROM item_pedido_compra WHERE numero_pedido = 4 AND codigo_barras = '7891000000998';

-- 7. PEDIDO_COMPRA
DELETE FROM pedido_compra WHERE numero_pedido = 4;

-- 8. ESTOQUE
DELETE FROM estoque WHERE cnpj_franquia = '99999999000199' AND codigo_barras = '7891000000998';

-- 9. FORNECEDOR_PRODUTO
DELETE FROM fornecedor_produto WHERE cnpj_fornecedor = '00000000000100' AND codigo_barras = '7891000000998';

-- 10. PRODUTO
DELETE FROM produto WHERE codigo_barras = '7891000000998';

-- 11. TELEFONE
DELETE FROM telefone WHERE id_telefone = 6;

-- 12. FORNECEDOR
DELETE FROM fornecedor WHERE cnpj_fornecedor = '00000000000100';

-- 13. CLIENTE
DELETE FROM cliente WHERE cpf_cliente = '20000000099';

-- 14. FUNCIONARIO
DELETE FROM funcionario WHERE matricula = 6;

-- 15. FRANQUIA
DELETE FROM franquia WHERE cnpj = '99999999000199';

-- 16. CIDADE
DELETE FROM cidade WHERE id_cidade = 5;

-- 17. ESTADO
DELETE FROM estado WHERE sigla = 'TO';
