-- =====================================================================
-- SIGEFS - Tópico 2.2: Inserts (carga inicial de dados)
--
-- Executado automaticamente na PRIMEIRA inicialização do container, depois
-- de 01_tabelas.sql. Insere os dados de teste em todas as 17 tabelas.
-- =====================================================================

-- 1. ESTADO
INSERT INTO estado (sigla, nome) VALUES
('GO', 'Goiás'),
('DF', 'Distrito Federal'),
('SP', 'São Paulo'),
('MG', 'Minas Gerais'),
('TO', 'Tocantins');

-- 2. CIDADE
INSERT INTO cidade (nome, id_uf) VALUES
('Goiânia', 'GO'),
('Aparecida de Goiânia', 'GO'),
('Brasília', 'DF'),
('São Paulo', 'SP'),
('Palmas', 'TO');

-- 3. FRANQUIA
INSERT INTO franquia (cnpj, nome_fantasia, tipo, rua, numero, bairro, id_cidade) VALUES
('11111111000101', 'SIGEFS Matriz & CD Goiás', 'MATRIZ', 'Av. Perimetral Norte', '1500', 'Setor Goiânia 2', 1),
('22222222000102', 'SIGEFS Bueno Express', 'FRANQUEADA', 'Av. T-63', '840', 'Setor Bueno', 1),
('33333333000103', 'SIGEFS Aparecida Shopping', 'FRANQUEADA', 'Av. Independência', 'S/N', 'Setor Serra Dourada', 2),
('44444444000104', 'SIGEFS Asa Sul', 'FRANQUEADA', 'CLS 204 Bloco B', '12', 'Asa Sul', 3),
('99999999000199', 'SIGEFS Unidade Temporária', 'FRANQUEADA', 'Rua 10', '99', 'Centro', 5);

-- 4. FUNCIONARIO
INSERT INTO funcionario (cpf, nome, cargo, salario, escala_trabalho, data_admissao, cnpj_franquia) VALUES
('10000000001', 'Carlos Eduardo Mendes', 'Gerente de Logística', 6500.00, 'Segunda a Sexta 08:00-17:00', '2023-03-10', '11111111000101'),
('10000000002', 'Mariana Silva Costa', 'Gerente de Loja', 5200.00, 'Escala 6x1 08:00-16:20', '2023-06-15', '22222222000102'),
('10000000003', 'Lucas Oliveira Santos', 'Operador de Caixa', 2100.00, 'Escala 6x1 14:00-22:20', '2024-01-20', '22222222000102'),
('10000000004', 'Fernanda Rocha Lima', 'Operadora de Caixa', 2150.00, 'Escala 6x1 08:00-16:20', '2024-02-05', '33333333000103'),
('10000000005', 'Rafael Almeida Souza', 'Operador de Caixa', 2200.00, 'Escala 6x1 13:00-21:20', '2024-04-12', '44444444000104'),
('10000000099', 'Funcionário Teste Temporário', 'Repositor', 1800.00, 'Escala 6x1 07:00-15:20', '2026-11-01', '99999999000199');

-- 5. CLIENTE
INSERT INTO cliente (cpf_cliente, nome, email, pontos_fidelidade) VALUES
('20000000001', 'Ana Paula Ferreira', 'ana.ferreira@email.com', 450),
('20000000002', 'Bruno Henrique Alves', 'bruno.alves@email.com', 120),
('20000000003', 'Camila Martins Pereira', NULL, 800),
('20000000004', 'Diego Rodrigues Nunes', 'diego.nunes@email.com', 50),
('20000000099', 'Cliente Teste Inativo', 'teste.inativo@email.com', 10);

-- 6. FORNECEDOR
INSERT INTO fornecedor (cnpj_fornecedor, razao_social, nome_contato, prazo_entrega_dias) VALUES
('55555555000155', 'Alimentos Cerrado S.A.', 'Roberto Campos', 3),
('66666666000166', 'Laticínios Vale Verde Ltda', 'Juliana Teixeira', 2),
('77777777000177', 'Bebidas Planalto Distribuidora', 'Marcos Vinícius', 5),
('88888888000188', 'Higiene & Limpeza Brasil Ind.', 'Patrícia Gomes', 7),
('00000000000100', 'Fornecedor Homologação Teste Ltda', 'Contato Teste', 10);

-- 7. TELEFONE
INSERT INTO telefone (numero, cnpj_franquia, cpf_cliente, cnpj_fornecedor) VALUES
('6232001001', '11111111000101', NULL, NULL),
('6232002002', '22222222000102', NULL, NULL),
('62999990001', NULL, '20000000001', NULL),
('62988880002', NULL, '20000000002', NULL),
('1133334444', NULL, NULL, '55555555000155'),
('62900009999', NULL, '20000000099', NULL);

-- 8. PRODUTO
INSERT INTO produto (codigo_barras, descricao, categoria, preco_custo, preco_venda) VALUES
('7891000000011', 'Arroz Tipo 1 Pacote 5kg', 'Mercearia', 19.50, 27.90),
('7891000000028', 'Feijão Carioca Tipo 1 1kg', 'Mercearia', 5.20, 8.49),
('7891000000035', 'Leite Integral UHT 1L', 'Laticínios', 3.40, 5.29),
('7891000000042', 'Café Torrado e Moído 500g', 'Mercearia', 11.80, 17.50),
('7891000000059', 'Detergente Líquido Neutro 500ml', 'Limpeza', 1.45, 2.69),
('7891000000998', 'Produto Descontinuado Teste', 'Outros', 1.00, 2.00);

-- 9. FORNECEDOR_PRODUTO
INSERT INTO fornecedor_produto (cnpj_fornecedor, codigo_barras, preco_fornecimento) VALUES
('55555555000155', '7891000000011', 19.50),
('55555555000155', '7891000000028', 5.20),
('55555555000155', '7891000000042', 11.80),
('66666666000166', '7891000000035', 3.40),
('77777777000177', '7891000000035', 3.55),
('88888888000188', '7891000000059', 1.45),
('00000000000100', '7891000000998', 1.00);

-- 10. ESTOQUE
INSERT INTO estoque (cnpj_franquia, codigo_barras, quantidade_atual) VALUES
('11111111000101', '7891000000011', 500),
('11111111000101', '7891000000028', 600),
('11111111000101', '7891000000035', 800),
('22222222000102', '7891000000011', 85),
('22222222000102', '7891000000035', 140),
('22222222000102', '7891000000042', 60),
('33333333000103', '7891000000011', 70),
('33333333000103', '7891000000059', 110),
('44444444000104', '7891000000028', 95),
('99999999000199', '7891000000998', 5);

-- 11. PEDIDO_COMPRA
INSERT INTO pedido_compra (data_pedido, data_recebimento, status, cnpj_matriz, cnpj_fornecedor) VALUES
('2026-11-10', '2026-11-13', 'RECEBIDO', '11111111000101', '55555555000155'),
('2026-11-18', '2026-11-20', 'RECEBIDO', '11111111000101', '66666666000166'),
('2026-11-28', NULL, 'PENDENTE', '11111111000101', '88888888000188'),
('2026-11-29', NULL, 'CANCELADO', '11111111000101', '00000000000100');

-- 12. ITEM_PEDIDO_COMPRA
INSERT INTO item_pedido_compra (numero_pedido, codigo_barras, quantidade_solicitada, preco_unitario_compra) VALUES
(1, '7891000000011', 300, 19.50),
(1, '7891000000028', 400, 5.20),
(2, '7891000000035', 500, 3.40),
(3, '7891000000059', 250, 1.45),
(4, '7891000000998', 10, 1.00);

-- 13. TRANSFERENCIA
INSERT INTO transferencia (data_transferencia, cnpj_origem, cnpj_destino) VALUES
('2026-11-15 09:30:00', '11111111000101', '22222222000102'),
('2026-11-16 14:15:00', '11111111000101', '33333333000103'),
('2026-11-22 10:00:00', '22222222000102', '33333333000103'),
('2026-11-30 08:00:00', '11111111000101', '99999999000199');

-- 14. ITEM_TRANSFERENCIA
INSERT INTO item_transferencia (id_transferencia, codigo_barras, quantidade_transferida) VALUES
(1, '7891000000011', 50),
(1, '7891000000035', 100),
(2, '7891000000011', 40),
(3, '7891000000035', 20),
(4, '7891000000998', 5);

-- 15. VENDA
INSERT INTO venda (data_hora, valor_total, forma_pagamento, cnpj_franquia, matricula_funcionario, cpf_cliente) VALUES
('2026-11-25 10:15:00', 61.09, 'PIX', '22222222000102', 3, '20000000001'),
('2026-11-25 11:40:00', 35.00, 'CARTAO_CREDITO', '22222222000102', 3, '20000000002'),
('2026-11-26 16:20:00', 33.28, 'CARTAO_DEBITO', '33333333000103', 4, '20000000003'),
('2026-11-27 18:05:00', 16.98, 'DINHEIRO', '44444444000104', 5, NULL),
('2026-11-30 09:00:00', 2.00, 'DINHEIRO', '99999999000199', 6, '20000000099');

-- 16. ITEM_VENDA
INSERT INTO item_venda (numero_cupom, codigo_barras, quantidade, preco_unitario) VALUES
(1, '7891000000011', 2, 27.90),
(1, '7891000000035', 1, 5.29),
(2, '7891000000042', 2, 17.50),
(3, '7891000000011', 1, 27.90),
(3, '7891000000059', 2, 2.69),
(4, '7891000000028', 2, 8.49),
(5, '7891000000998', 1, 2.00);

-- 17. RESGATE_FIDELIDADE
INSERT INTO resgate_fidelidade (data_resgate, pontos_utilizados, descricao_beneficio, cpf_cliente, numero_cupom) VALUES
('2026-11-25 10:15:00', 100, 'Desconto de R$ 10,00 no caixa', '20000000001', 1),
('2026-11-26 16:20:00', 200, 'Vale-compras R$ 20,00', '20000000003', 3),
('2026-11-28 14:00:00', 50, 'Brinde Ecobag SIGEFS', '20000000002', NULL),
('2026-11-30 09:05:00', 10, 'Resgate Teste Cancelado', '20000000099', 5);
