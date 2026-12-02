-- =====================================================================
-- SIGEFS - Tópico 2.5: Selects
--
-- Estado do banco considerado: 01_tabelas -> 02_inserts -> 03_deletes ->
-- 04_updates -> 05_selects (a ordem da numeração dos arquivos).
--
-- Observação: o faturamento é sempre calculado a partir dos itens
-- (quantidade * preco_unitario), que é o valor detalhado de cada venda.
--
-- Cada consulta é precedida de um cabeçalho "-- [2.5.x.y]" com o que ela
-- responde. Os resultados da execução estão em 05_selects_resultados.md.
-- =====================================================================


-- =====================================================================
-- 2.5.1  SELECTS BÁSICOS DAS TABELAS
-- =====================================================================

-- [2.5.1.1] Estados cadastrados
SELECT * FROM estado ORDER BY sigla;

-- [2.5.1.2] Cidades cadastradas
SELECT * FROM cidade ORDER BY id_cidade;

-- [2.5.1.3] Unidades da rede (Matriz e franqueadas)
SELECT * FROM franquia ORDER BY cnpj;

-- [2.5.1.4] Funcionários
SELECT * FROM funcionario ORDER BY matricula;

-- [2.5.1.5] Clientes
SELECT * FROM cliente ORDER BY cpf_cliente;

-- [2.5.1.6] Fornecedores
SELECT * FROM fornecedor ORDER BY cnpj_fornecedor;

-- [2.5.1.7] Telefones
SELECT * FROM telefone ORDER BY id_telefone;

-- [2.5.1.8] Produtos
SELECT * FROM produto ORDER BY codigo_barras;

-- [2.5.1.9] Produtos oferecidos por cada fornecedor
SELECT * FROM fornecedor_produto ORDER BY cnpj_fornecedor, codigo_barras;

-- [2.5.1.10] Estoque por unidade
SELECT * FROM estoque ORDER BY cnpj_franquia, codigo_barras;

-- [2.5.1.11] Pedidos de compra
SELECT * FROM pedido_compra ORDER BY numero_pedido;

-- [2.5.1.12] Itens dos pedidos de compra
SELECT * FROM item_pedido_compra ORDER BY numero_pedido, codigo_barras;

-- [2.5.1.13] Transferências entre unidades
SELECT * FROM transferencia ORDER BY id_transferencia;

-- [2.5.1.14] Itens das transferências
SELECT * FROM item_transferencia ORDER BY id_transferencia, codigo_barras;

-- [2.5.1.15] Vendas
SELECT * FROM venda ORDER BY numero_cupom;

-- [2.5.1.16] Itens das vendas
SELECT * FROM item_venda ORDER BY numero_cupom, codigo_barras;

-- [2.5.1.17] Resgates do programa de fidelidade
SELECT * FROM resgate_fidelidade ORDER BY id_resgate;


-- =====================================================================
-- 2.5.2  SELECTS BÁSICOS RENOMEANDO CAMPOS
-- =====================================================================

-- [2.5.2.1] Tabela de preços com margem de lucro de cada produto
SELECT p.descricao                    AS "Produto",
       p.categoria                    AS "Categoria",
       p.preco_custo                  AS "Custo (R$)",
       p.preco_venda                  AS "Preço de venda (R$)",
       p.preco_venda - p.preco_custo  AS "Lucro unitário (R$)",
       ROUND((p.preco_venda - p.preco_custo) / NULLIF(p.preco_custo, 0) * 100, 1) AS "Margem (%)"
FROM produto AS p
ORDER BY p.descricao;

-- [2.5.2.2] Ficha dos clientes do programa de fidelidade
SELECT c.nome                              AS "Cliente",
       c.cpf_cliente                       AS "CPF",
       COALESCE(c.email, '(não informado)') AS "E-mail",
       c.pontos_fidelidade                 AS "Saldo de pontos"
FROM cliente AS c
ORDER BY c.nome;


-- =====================================================================
-- 2.5.3  INNER JOIN COM 2 OU MAIS TABELAS
-- =====================================================================

-- [2.5.3.1] Funcionários e a unidade onde trabalham
SELECT f.matricula, f.nome, f.cargo, fr.nome_fantasia AS unidade
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
ORDER BY f.matricula;

-- [2.5.3.2] Cidades com o nome do estado
SELECT c.nome AS cidade, e.sigla AS uf, e.nome AS estado
FROM cidade c
INNER JOIN estado e ON e.sigla = c.id_uf
ORDER BY c.nome;

-- [2.5.3.3] Estoque com a descrição do produto
SELECT es.cnpj_franquia, p.descricao, es.quantidade_atual
FROM estoque es
INNER JOIN produto p ON p.codigo_barras = es.codigo_barras
ORDER BY es.cnpj_franquia, p.descricao;

-- [2.5.3.4] Vendas e o operador de caixa responsável
SELECT v.numero_cupom, v.data_hora, v.forma_pagamento, f.nome AS operador
FROM venda v
INNER JOIN funcionario f ON f.matricula = v.matricula_funcionario
ORDER BY v.numero_cupom;

-- [2.5.3.5] Resgates de fidelidade com o nome do cliente
SELECT r.id_resgate, c.nome AS cliente, r.pontos_utilizados, r.descricao_beneficio
FROM resgate_fidelidade r
INNER JOIN cliente c ON c.cpf_cliente = r.cpf_cliente
ORDER BY r.id_resgate;


-- =====================================================================
-- 2.5.4  INNER JOIN COM MAIS DE 2 TABELAS E CONDIÇÕES
-- =====================================================================

-- [2.5.4.1] Itens de Mercearia vendidos, com a unidade e o subtotal
SELECT v.numero_cupom, fr.nome_fantasia AS unidade, p.descricao,
       iv.quantidade, iv.preco_unitario,
       iv.quantidade * iv.preco_unitario AS subtotal
FROM item_venda iv
INNER JOIN venda    v  ON v.numero_cupom   = iv.numero_cupom
INNER JOIN produto  p  ON p.codigo_barras  = iv.codigo_barras
INNER JOIN franquia fr ON fr.cnpj          = v.cnpj_franquia
WHERE p.categoria = 'Mercearia'
ORDER BY v.numero_cupom, p.descricao;

-- [2.5.4.2] Unidades localizadas em Goiás, com cidade e estado
SELECT fr.nome_fantasia, fr.tipo, c.nome AS cidade, e.nome AS estado
FROM franquia fr
INNER JOIN cidade c ON c.id_cidade = fr.id_cidade
INNER JOIN estado e ON e.sigla     = c.id_uf
WHERE e.sigla = 'GO'
ORDER BY fr.nome_fantasia;

-- [2.5.4.3] Itens dos pedidos recebidos a partir de 15/11/2026
SELECT pc.numero_pedido, fo.razao_social AS fornecedor, p.descricao,
       ipc.quantidade_solicitada, ipc.preco_unitario_compra,
       pc.data_recebimento
FROM pedido_compra pc
INNER JOIN fornecedor         fo  ON fo.cnpj_fornecedor = pc.cnpj_fornecedor
INNER JOIN item_pedido_compra ipc ON ipc.numero_pedido  = pc.numero_pedido
INNER JOIN produto            p   ON p.codigo_barras    = ipc.codigo_barras
WHERE pc.data_recebimento >= '2026-11-15'
ORDER BY pc.numero_pedido, p.descricao;

-- [2.5.4.4] Transferências que saíram da Matriz: destino, produto e quantidade
SELECT t.id_transferencia, t.data_transferencia,
       ori.nome_fantasia AS origem, des.nome_fantasia AS destino,
       p.descricao, it.quantidade_transferida
FROM transferencia t
INNER JOIN franquia           ori ON ori.cnpj           = t.cnpj_origem
INNER JOIN franquia           des ON des.cnpj           = t.cnpj_destino
INNER JOIN item_transferencia it  ON it.id_transferencia = t.id_transferencia
INNER JOIN produto            p   ON p.codigo_barras    = it.codigo_barras
WHERE ori.tipo = 'MATRIZ'
ORDER BY t.id_transferencia, p.descricao;

-- [2.5.4.5] Fornecedores que cobram acima do preço de custo cadastrado do produto
SELECT fo.razao_social AS fornecedor, p.descricao,
       p.preco_custo, fp.preco_fornecimento,
       fp.preco_fornecimento - p.preco_custo AS diferenca
FROM fornecedor_produto fp
INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = fp.cnpj_fornecedor
INNER JOIN produto    p  ON p.codigo_barras    = fp.codigo_barras
WHERE fp.preco_fornecimento > p.preco_custo;


-- =====================================================================
-- 2.5.5  UNION COM 2 OU MAIS TABELAS
-- =====================================================================

-- [2.5.5.1] Agenda telefônica única: telefones de unidades, clientes e fornecedores
SELECT 'Unidade' AS tipo_contato, fr.nome_fantasia AS nome, t.numero
FROM telefone t INNER JOIN franquia fr ON fr.cnpj = t.cnpj_franquia
UNION
SELECT 'Cliente', c.nome, t.numero
FROM telefone t INNER JOIN cliente c ON c.cpf_cliente = t.cpf_cliente
UNION
SELECT 'Fornecedor', fo.razao_social, t.numero
FROM telefone t INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = t.cnpj_fornecedor
ORDER BY tipo_contato, nome;

-- [2.5.5.2] Cadastro de pessoas jurídicas: unidades da rede e fornecedores
SELECT cnpj, nome_fantasia AS nome, 'Unidade da rede' AS papel FROM franquia
UNION
SELECT cnpj_fornecedor, razao_social, 'Fornecedor' FROM fornecedor
ORDER BY papel, nome;

-- [2.5.5.3] Cadastro de pessoas físicas: funcionários e clientes
SELECT cpf, nome, 'Funcionário' AS vinculo FROM funcionario
UNION
SELECT cpf_cliente, nome, 'Cliente' FROM cliente
ORDER BY nome;

-- [2.5.5.4] Extrato de movimentações de estoque: compras recebidas, transferências e vendas (UNION ALL)
SELECT pc.data_recebimento::timestamp AS data, 'Entrada (compra)' AS movimento,
       ipc.codigo_barras, ipc.quantidade_solicitada AS quantidade
FROM pedido_compra pc
INNER JOIN item_pedido_compra ipc ON ipc.numero_pedido = pc.numero_pedido
WHERE pc.status = 'RECEBIDO'
UNION ALL
SELECT t.data_transferencia, 'Transferência', it.codigo_barras, it.quantidade_transferida
FROM transferencia t
INNER JOIN item_transferencia it ON it.id_transferencia = t.id_transferencia
UNION ALL
SELECT v.data_hora, 'Saída (venda)', iv.codigo_barras, iv.quantidade
FROM venda v
INNER JOIN item_venda iv ON iv.numero_cupom = v.numero_cupom
ORDER BY data, movimento;

-- [2.5.5.5] Produtos que tiveram alguma movimentação (UNION elimina repetidos)
SELECT m.codigo_barras, p.descricao
FROM (
    SELECT codigo_barras FROM item_venda
    UNION
    SELECT codigo_barras FROM item_pedido_compra
    UNION
    SELECT codigo_barras FROM item_transferencia
) AS m
INNER JOIN produto p ON p.codigo_barras = m.codigo_barras
ORDER BY p.descricao;


-- =====================================================================
-- 2.5.6  LEFT JOIN
-- =====================================================================

-- [2.5.6.1] Estados e suas cidades (inclui estados sem cidade cadastrada)
SELECT e.sigla, e.nome AS estado, c.nome AS cidade
FROM estado e
LEFT JOIN cidade c ON c.id_uf = e.sigla
ORDER BY e.sigla, c.nome;

-- [2.5.6.2] Funcionários e as vendas que registraram (inclui quem não vendeu)
SELECT f.matricula, f.nome, f.cargo, v.numero_cupom, v.data_hora
FROM funcionario f
LEFT JOIN venda v ON v.matricula_funcionario = f.matricula
ORDER BY f.matricula, v.numero_cupom;

-- [2.5.6.3] Clientes e seus telefones (inclui clientes sem telefone)
SELECT c.nome, c.email, t.numero AS telefone
FROM cliente c
LEFT JOIN telefone t ON t.cpf_cliente = c.cpf_cliente
ORDER BY c.nome;

-- [2.5.6.4] Produtos e os pedidos de compra em que aparecem (inclui nunca comprados)
SELECT p.descricao, ipc.numero_pedido, ipc.quantidade_solicitada
FROM produto p
LEFT JOIN item_pedido_compra ipc ON ipc.codigo_barras = p.codigo_barras
ORDER BY p.descricao, ipc.numero_pedido;

-- [2.5.6.5] Vendas e o resgate de fidelidade aplicado (inclui vendas sem resgate)
SELECT v.numero_cupom, v.data_hora, v.cpf_cliente,
       r.pontos_utilizados, r.descricao_beneficio
FROM venda v
LEFT JOIN resgate_fidelidade r ON r.numero_cupom = v.numero_cupom
ORDER BY v.numero_cupom;


-- =====================================================================
-- 2.5.7  OUTER JOIN (FULL OUTER JOIN)
-- =====================================================================

-- [2.5.7.1] Clientes x vendas: clientes que nunca compraram e vendas sem cliente identificado
SELECT c.nome AS cliente, v.numero_cupom, v.data_hora
FROM cliente c
FULL OUTER JOIN venda v ON v.cpf_cliente = c.cpf_cliente
ORDER BY v.numero_cupom, c.nome;

-- [2.5.7.2] Comparação do estoque da Matriz com o da unidade Bueno
SELECT COALESCE(m.codigo_barras, b.codigo_barras) AS codigo_barras,
       m.quantidade_atual AS qtd_matriz,
       b.quantidade_atual AS qtd_bueno
FROM (SELECT * FROM estoque WHERE cnpj_franquia = '11111111000101') m
FULL OUTER JOIN
     (SELECT * FROM estoque WHERE cnpj_franquia = '22222222000102') b
  ON b.codigo_barras = m.codigo_barras
ORDER BY codigo_barras;

-- [2.5.7.3] Unidades como origem x como destino de transferências
SELECT COALESCE(o.cnpj, d.cnpj) AS cnpj,
       o.qtd_envios, d.qtd_recebimentos
FROM (SELECT cnpj_origem AS cnpj, COUNT(*) AS qtd_envios
      FROM transferencia GROUP BY cnpj_origem) o
FULL OUTER JOIN
     (SELECT cnpj_destino AS cnpj, COUNT(*) AS qtd_recebimentos
      FROM transferencia GROUP BY cnpj_destino) d
  ON d.cnpj = o.cnpj
ORDER BY cnpj;

-- [2.5.7.4] Unidades com telefone cadastrado x unidades que realizaram vendas
SELECT COALESCE(t.cnpj, v.cnpj) AS cnpj,
       t.telefone, v.qtd_vendas
FROM (SELECT cnpj_franquia AS cnpj, numero AS telefone
      FROM telefone WHERE cnpj_franquia IS NOT NULL) t
FULL OUTER JOIN
     (SELECT cnpj_franquia AS cnpj, COUNT(*) AS qtd_vendas
      FROM venda GROUP BY cnpj_franquia) v
  ON v.cnpj = t.cnpj
ORDER BY cnpj;

-- [2.5.7.5] Quantidade comprada x quantidade vendida por produto
SELECT COALESCE(c.codigo_barras, v.codigo_barras) AS codigo_barras,
       c.qtd_comprada, v.qtd_vendida
FROM (SELECT codigo_barras, SUM(quantidade_solicitada) AS qtd_comprada
      FROM item_pedido_compra GROUP BY codigo_barras) c
FULL OUTER JOIN
     (SELECT codigo_barras, SUM(quantidade) AS qtd_vendida
      FROM item_venda GROUP BY codigo_barras) v
  ON v.codigo_barras = c.codigo_barras
ORDER BY codigo_barras;


-- =====================================================================
-- 2.5.8  ORDENAÇÃO COM JOINS
-- =====================================================================

-- [2.5.8.1] Funcionários por unidade, do maior para o menor salário
SELECT fr.nome_fantasia AS unidade, f.nome, f.cargo, f.salario
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
ORDER BY fr.nome_fantasia ASC, f.salario DESC;

-- [2.5.8.2] Posições de estoque da maior para a menor quantidade
SELECT fr.nome_fantasia AS unidade, p.descricao, es.quantidade_atual
FROM estoque es
INNER JOIN franquia fr ON fr.cnpj          = es.cnpj_franquia
INNER JOIN produto  p  ON p.codigo_barras  = es.codigo_barras
ORDER BY es.quantidade_atual DESC, fr.nome_fantasia;

-- [2.5.8.3] Itens vendidos do maior para o menor subtotal
SELECT iv.numero_cupom, p.descricao, iv.quantidade, iv.preco_unitario,
       iv.quantidade * iv.preco_unitario AS subtotal
FROM item_venda iv
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
ORDER BY subtotal DESC, iv.numero_cupom;

-- [2.5.8.4] Vendas da mais recente para a mais antiga, com unidade e operador
SELECT v.numero_cupom, v.data_hora, fr.nome_fantasia AS unidade,
       f.nome AS operador, v.forma_pagamento
FROM venda v
INNER JOIN franquia    fr ON fr.cnpj      = v.cnpj_franquia
INNER JOIN funcionario f  ON f.matricula  = v.matricula_funcionario
ORDER BY v.data_hora DESC;

-- [2.5.8.5] Cotação de fornecedores por produto, do mais barato para o mais caro
SELECT p.descricao, fo.razao_social AS fornecedor,
       fp.preco_fornecimento, fo.prazo_entrega_dias
FROM fornecedor_produto fp
INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = fp.cnpj_fornecedor
INNER JOIN produto    p  ON p.codigo_barras    = fp.codigo_barras
ORDER BY p.descricao, fp.preco_fornecimento ASC;


-- =====================================================================
-- 2.5.9  AGRUPAMENTO COM CONDIÇÕES
-- =====================================================================

-- [2.5.9.1] Faturamento por unidade apenas das vendas com cliente identificado
SELECT v.cnpj_franquia,
       COUNT(DISTINCT v.numero_cupom)        AS qtd_vendas,
       SUM(iv.quantidade * iv.preco_unitario) AS faturamento
FROM venda v
INNER JOIN item_venda iv ON iv.numero_cupom = v.numero_cupom
WHERE v.cpf_cliente IS NOT NULL
GROUP BY v.cnpj_franquia;

-- [2.5.9.2] Estoque de cada produto somando apenas as unidades franqueadas
SELECT es.codigo_barras,
       COUNT(*)                AS qtd_unidades,
       SUM(es.quantidade_atual) AS total_em_loja,
       MIN(es.quantidade_atual) AS menor_estoque,
       MAX(es.quantidade_atual) AS maior_estoque
FROM estoque es
INNER JOIN franquia fr ON fr.cnpj = es.cnpj_franquia
WHERE fr.tipo = 'FRANQUEADA'
GROUP BY es.codigo_barras;

-- [2.5.9.3] Folha de pagamento por cidade, considerando só unidades de Goiás
SELECT c.nome                   AS cidade,
       COUNT(*)                 AS qtd_funcionarios,
       SUM(f.salario)           AS folha_total,
       ROUND(AVG(f.salario), 2) AS salario_medio,
       MIN(f.salario)           AS menor_salario,
       MAX(f.salario)           AS maior_salario
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj      = f.cnpj_franquia
INNER JOIN cidade   c  ON c.id_cidade  = fr.id_cidade
WHERE c.id_uf = 'GO'
GROUP BY c.nome;

-- [2.5.9.4] Unidades vendidas por categoria em pagamentos com cartão
SELECT p.categoria,
       SUM(iv.quantidade)                     AS unidades_vendidas,
       SUM(iv.quantidade * iv.preco_unitario) AS valor_vendido
FROM item_venda iv
INNER JOIN venda   v ON v.numero_cupom  = iv.numero_cupom
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
WHERE v.forma_pagamento IN ('CARTAO_CREDITO', 'CARTAO_DEBITO')
GROUP BY p.categoria;

-- [2.5.9.5] Quantidade distribuída pela Matriz por produto (só transferências saídas da Matriz)
SELECT it.codigo_barras,
       COUNT(*)                     AS qtd_envios,
       SUM(it.quantidade_transferida) AS total_distribuido
FROM transferencia t
INNER JOIN item_transferencia it ON it.id_transferencia = t.id_transferencia
INNER JOIN franquia           fr ON fr.cnpj             = t.cnpj_origem
WHERE fr.tipo = 'MATRIZ'
GROUP BY it.codigo_barras;


-- =====================================================================
-- 2.5.10  ORDENAÇÃO COM AGRUPAMENTO E CONDIÇÕES DO AGRUPAMENTO (HAVING)
-- =====================================================================

-- [2.5.10.1] Unidades com faturamento acima de R$ 30,00, da maior para a menor
SELECT fr.nome_fantasia AS unidade,
       SUM(iv.quantidade * iv.preco_unitario) AS faturamento
FROM venda v
INNER JOIN item_venda iv ON iv.numero_cupom = v.numero_cupom
INNER JOIN franquia   fr ON fr.cnpj         = v.cnpj_franquia
GROUP BY fr.cnpj, fr.nome_fantasia
HAVING SUM(iv.quantidade * iv.preco_unitario) > 30
ORDER BY faturamento DESC;

-- [2.5.10.2] Produtos com 2 ou mais unidades vendidas, dos mais vendidos para os menos
SELECT p.descricao, SUM(iv.quantidade) AS unidades_vendidas
FROM item_venda iv
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
GROUP BY p.codigo_barras, p.descricao
HAVING SUM(iv.quantidade) >= 2
ORDER BY unidades_vendidas DESC, p.descricao;

-- [2.5.10.3] Categorias com mais de 500 itens em estoque na rede
SELECT p.categoria, SUM(es.quantidade_atual) AS total_estoque
FROM estoque es
INNER JOIN produto p ON p.codigo_barras = es.codigo_barras
GROUP BY p.categoria
HAVING SUM(es.quantidade_atual) > 500
ORDER BY total_estoque DESC;

-- [2.5.10.4] Clientes que já resgataram 100 pontos ou mais
SELECT c.nome, COUNT(*) AS qtd_resgates, SUM(r.pontos_utilizados) AS pontos_resgatados
FROM resgate_fidelidade r
INNER JOIN cliente c ON c.cpf_cliente = r.cpf_cliente
GROUP BY c.cpf_cliente, c.nome
HAVING SUM(r.pontos_utilizados) >= 100
ORDER BY pontos_resgatados DESC;

-- [2.5.10.5] Unidades com salário médio acima de R$ 2.200,00
SELECT fr.nome_fantasia AS unidade,
       COUNT(*)                AS qtd_funcionarios,
       ROUND(AVG(f.salario), 2) AS salario_medio
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
GROUP BY fr.cnpj, fr.nome_fantasia
HAVING AVG(f.salario) > 2200
ORDER BY salario_medio DESC;
