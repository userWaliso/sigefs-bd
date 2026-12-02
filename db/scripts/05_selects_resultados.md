## **2.5. Selects**

Estado do banco considerado: scripts executados na ordem da numeração do repositório (`01_tabelas` → `02_inserts` → `03_deletes` → `04_updates` → `05_selects`). Os resultados abaixo são a saída real da execução no PostgreSQL 16 (valores vazios aparecem como `NULL`).

### **2.5.1. Selects básicos das tabelas**

**2.5.1.1. Estados cadastrados**

```sql
SELECT * FROM estado ORDER BY sigla;
```

| sigla | nome |
|---|---|
| DF | Distrito Federal |
| GO | Estado de Goiás |
| MG | Minas Gerais |
| SP | São Paulo |

*(4 linhas)*

**2.5.1.2. Cidades cadastradas**

```sql
SELECT * FROM cidade ORDER BY id_cidade;
```

| id_cidade | nome | id_uf |
|---|---|---|
| 1 | Goiânia | GO |
| 2 | Aparecida de Goiânia | GO |
| 3 | Brasília | DF |
| 4 | São Paulo | SP |

*(4 linhas)*

**2.5.1.3. Unidades da rede (Matriz e franqueadas)**

```sql
SELECT * FROM franquia ORDER BY cnpj;
```

| cnpj | nome_fantasia | tipo | rua | numero | bairro | id_cidade |
|---|---|---|---|---|---|---|
| 11111111000101 | SIGEFS Matriz & CD Goiás | MATRIZ | Av. Perimetral Norte | 1500 | Setor Goiânia 2 | 1 |
| 22222222000102 | SIGEFS Bueno Prime | FRANQUEADA | Av. T-63 | 840 | Setor Bueno | 1 |
| 33333333000103 | SIGEFS Aparecida Shopping | FRANQUEADA | Av. Independência | S/N | Setor Serra Dourada | 2 |
| 44444444000104 | SIGEFS Asa Sul | FRANQUEADA | CLS 204 Bloco B | 12 | Asa Sul | 3 |

*(4 linhas)*

**2.5.1.4. Funcionários**

```sql
SELECT * FROM funcionario ORDER BY matricula;
```

| matricula | cpf | nome | cargo | salario | escala_trabalho | data_admissao | cnpj_franquia |
|---|---|---|---|---|---|---|---|
| 1 | 10000000001 | Carlos Eduardo Mendes | Gerente de Logística | 6500.00 | Segunda a Sexta 08:00-17:00 | 2023-03-10 | 11111111000101 |
| 2 | 10000000002 | Mariana Silva Costa | Gerente de Loja | 5200.00 | Escala 6x1 08:00-16:20 | 2023-06-15 | 22222222000102 |
| 3 | 10000000003 | Lucas Oliveira Santos | Operador de Caixa | 2205.00 | Escala 6x1 14:00-22:20 | 2024-01-20 | 22222222000102 |
| 4 | 10000000004 | Fernanda Rocha Lima | Operadora de Caixa | 2150.00 | Escala 6x1 08:00-16:20 | 2024-02-05 | 33333333000103 |
| 5 | 10000000005 | Rafael Almeida Souza | Operador de Caixa | 2310.00 | Escala 6x1 13:00-21:20 | 2024-04-12 | 44444444000104 |

*(5 linhas)*

**2.5.1.5. Clientes**

```sql
SELECT * FROM cliente ORDER BY cpf_cliente;
```

| cpf_cliente | nome | email | pontos_fidelidade |
|---|---|---|---|
| 20000000001 | Ana Paula Ferreira | ana.ferreira@email.com | 510 |
| 20000000002 | Bruno Henrique Alves | bruno.alves@email.com | 120 |
| 20000000003 | Camila Martins Pereira | NULL | 800 |
| 20000000004 | Diego Rodrigues Nunes | diego.nunes@email.com | 50 |

*(4 linhas)*

**2.5.1.6. Fornecedores**

```sql
SELECT * FROM fornecedor ORDER BY cnpj_fornecedor;
```

| cnpj_fornecedor | razao_social | nome_contato | prazo_entrega_dias |
|---|---|---|---|
| 55555555000155 | Alimentos Cerrado S.A. | Roberto Campos | 3 |
| 66666666000166 | Laticínios Vale Verde Ltda | Juliana Teixeira | 2 |
| 77777777000177 | Bebidas Planalto Distribuidora | Marcos Vinícius | 4 |
| 88888888000188 | Higiene & Limpeza Brasil Ind. | Patrícia Gomes | 7 |

*(4 linhas)*

**2.5.1.7. Telefones**

```sql
SELECT * FROM telefone ORDER BY id_telefone;
```

| id_telefone | numero | cnpj_franquia | cpf_cliente | cnpj_fornecedor |
|---|---|---|---|---|
| 1 | 6232001001 | 11111111000101 | NULL | NULL |
| 2 | 6232002002 | 22222222000102 | NULL | NULL |
| 3 | 62999991111 | NULL | 20000000001 | NULL |
| 4 | 62988880002 | NULL | 20000000002 | NULL |
| 5 | 1133334444 | NULL | NULL | 55555555000155 |

*(5 linhas)*

**2.5.1.8. Produtos**

```sql
SELECT * FROM produto ORDER BY codigo_barras;
```

| codigo_barras | descricao | categoria | preco_custo | preco_venda |
|---|---|---|---|---|
| 7891000000011 | Arroz Tipo 1 Pacote 5kg | Mercearia | 19.50 | 28.90 |
| 7891000000028 | Feijão Carioca Tipo 1 1kg | Mercearia | 5.20 | 8.49 |
| 7891000000035 | Leite Integral UHT 1L | Laticínios | 3.40 | 5.29 |
| 7891000000042 | Café Torrado e Moído 500g | Mercearia | 11.80 | 17.50 |
| 7891000000059 | Detergente Líquido Neutro 500ml | Limpeza | 1.45 | 2.69 |

*(5 linhas)*

**2.5.1.9. Produtos oferecidos por cada fornecedor**

```sql
SELECT * FROM fornecedor_produto ORDER BY cnpj_fornecedor, codigo_barras;
```

| cnpj_fornecedor | codigo_barras | preco_fornecimento |
|---|---|---|
| 55555555000155 | 7891000000011 | 19.50 |
| 55555555000155 | 7891000000028 | 5.20 |
| 55555555000155 | 7891000000042 | 11.80 |
| 66666666000166 | 7891000000035 | 3.40 |
| 77777777000177 | 7891000000035 | 3.45 |
| 88888888000188 | 7891000000059 | 1.45 |

*(6 linhas)*

**2.5.1.10. Estoque por unidade**

```sql
SELECT * FROM estoque ORDER BY cnpj_franquia, codigo_barras;
```

| cnpj_franquia | codigo_barras | quantidade_atual |
|---|---|---|
| 11111111000101 | 7891000000011 | 500 |
| 11111111000101 | 7891000000028 | 600 |
| 11111111000101 | 7891000000035 | 800 |
| 22222222000102 | 7891000000011 | 83 |
| 22222222000102 | 7891000000035 | 140 |
| 22222222000102 | 7891000000042 | 60 |
| 33333333000103 | 7891000000011 | 70 |
| 33333333000103 | 7891000000059 | 110 |
| 44444444000104 | 7891000000028 | 95 |

*(9 linhas)*

**2.5.1.11. Pedidos de compra**

```sql
SELECT * FROM pedido_compra ORDER BY numero_pedido;
```

| numero_pedido | data_pedido | data_recebimento | status | cnpj_matriz | cnpj_fornecedor |
|---|---|---|---|---|---|
| 1 | 2026-11-10 | 2026-11-13 | RECEBIDO | 11111111000101 | 55555555000155 |
| 2 | 2026-11-18 | 2026-11-20 | RECEBIDO | 11111111000101 | 66666666000166 |
| 3 | 2026-11-28 | 2026-11-30 | RECEBIDO | 11111111000101 | 88888888000188 |

*(3 linhas)*

**2.5.1.12. Itens dos pedidos de compra**

```sql
SELECT * FROM item_pedido_compra ORDER BY numero_pedido, codigo_barras;
```

| numero_pedido | codigo_barras | quantidade_solicitada | preco_unitario_compra |
|---|---|---|---|
| 1 | 7891000000011 | 300 | 19.50 |
| 1 | 7891000000028 | 400 | 5.20 |
| 2 | 7891000000035 | 500 | 3.40 |
| 3 | 7891000000059 | 300 | 1.45 |

*(4 linhas)*

**2.5.1.13. Transferências entre unidades**

```sql
SELECT * FROM transferencia ORDER BY id_transferencia;
```

| id_transferencia | data_transferencia | cnpj_origem | cnpj_destino |
|---|---|---|---|
| 1 | 2026-11-15 09:30:00 | 11111111000101 | 22222222000102 |
| 2 | 2026-11-16 14:15:00 | 11111111000101 | 33333333000103 |
| 3 | 2026-11-22 11:30:00 | 22222222000102 | 33333333000103 |

*(3 linhas)*

**2.5.1.14. Itens das transferências**

```sql
SELECT * FROM item_transferencia ORDER BY id_transferencia, codigo_barras;
```

| id_transferencia | codigo_barras | quantidade_transferida |
|---|---|---|
| 1 | 7891000000011 | 50 |
| 1 | 7891000000035 | 100 |
| 2 | 7891000000011 | 40 |
| 3 | 7891000000035 | 25 |

*(4 linhas)*

**2.5.1.15. Vendas**

```sql
SELECT * FROM venda ORDER BY numero_cupom;
```

| numero_cupom | data_hora | valor_total | forma_pagamento | cnpj_franquia | matricula_funcionario | cpf_cliente |
|---|---|---|---|---|---|---|
| 1 | 2026-11-25 10:15:00 | 61.09 | PIX | 22222222000102 | 3 | 20000000001 |
| 2 | 2026-11-25 11:40:00 | 35.00 | CARTAO_CREDITO | 22222222000102 | 3 | 20000000002 |
| 3 | 2026-11-26 16:20:00 | 33.28 | CARTAO_DEBITO | 33333333000103 | 4 | 20000000003 |
| 4 | 2026-11-27 18:05:00 | 16.98 | PIX | 44444444000104 | 5 | NULL |

*(4 linhas)*

**2.5.1.16. Itens das vendas**

```sql
SELECT * FROM item_venda ORDER BY numero_cupom, codigo_barras;
```

| numero_cupom | codigo_barras | quantidade | preco_unitario |
|---|---|---|---|
| 1 | 7891000000011 | 3 | 27.90 |
| 1 | 7891000000035 | 1 | 5.29 |
| 2 | 7891000000042 | 2 | 17.50 |
| 3 | 7891000000011 | 1 | 27.90 |
| 3 | 7891000000059 | 2 | 2.69 |
| 4 | 7891000000028 | 2 | 8.49 |

*(6 linhas)*

**2.5.1.17. Resgates do programa de fidelidade**

```sql
SELECT * FROM resgate_fidelidade ORDER BY id_resgate;
```

| id_resgate | data_resgate | pontos_utilizados | descricao_beneficio | cpf_cliente | numero_cupom |
|---|---|---|---|---|---|
| 1 | 2026-11-25 10:15:00 | 100 | Desconto de R$ 10,00 aplicado no cupom #1 | 20000000001 | 1 |
| 2 | 2026-11-26 16:20:00 | 200 | Vale-compras R$ 20,00 | 20000000003 | 3 |
| 3 | 2026-11-28 14:00:00 | 50 | Brinde Ecobag SIGEFS | 20000000002 | NULL |

*(3 linhas)*

### **2.5.2. Selects básicos renomeando campos**

**2.5.2.1. Tabela de preços com margem de lucro de cada produto**

```sql
SELECT p.descricao                    AS "Produto",
       p.categoria                    AS "Categoria",
       p.preco_custo                  AS "Custo (R$)",
       p.preco_venda                  AS "Preço de venda (R$)",
       p.preco_venda - p.preco_custo  AS "Lucro unitário (R$)",
       ROUND((p.preco_venda - p.preco_custo) / NULLIF(p.preco_custo, 0) * 100, 1) AS "Margem (%)"
FROM produto AS p
ORDER BY p.descricao;
```

| Produto | Categoria | Custo (R$) | Preço de venda (R$) | Lucro unitário (R$) | Margem (%) |
|---|---|---|---|---|---|
| Arroz Tipo 1 Pacote 5kg | Mercearia | 19.50 | 28.90 | 9.40 | 48.2 |
| Café Torrado e Moído 500g | Mercearia | 11.80 | 17.50 | 5.70 | 48.3 |
| Detergente Líquido Neutro 500ml | Limpeza | 1.45 | 2.69 | 1.24 | 85.5 |
| Feijão Carioca Tipo 1 1kg | Mercearia | 5.20 | 8.49 | 3.29 | 63.3 |
| Leite Integral UHT 1L | Laticínios | 3.40 | 5.29 | 1.89 | 55.6 |

*(5 linhas)*

**2.5.2.2. Ficha dos clientes do programa de fidelidade**

```sql
SELECT c.nome                              AS "Cliente",
       c.cpf_cliente                       AS "CPF",
       COALESCE(c.email, '(não informado)') AS "E-mail",
       c.pontos_fidelidade                 AS "Saldo de pontos"
FROM cliente AS c
ORDER BY c.nome;
```

| Cliente | CPF | E-mail | Saldo de pontos |
|---|---|---|---|
| Ana Paula Ferreira | 20000000001 | ana.ferreira@email.com | 510 |
| Bruno Henrique Alves | 20000000002 | bruno.alves@email.com | 120 |
| Camila Martins Pereira | 20000000003 | (não informado) | 800 |
| Diego Rodrigues Nunes | 20000000004 | diego.nunes@email.com | 50 |

*(4 linhas)*

### **2.5.3. Inner join com 2 ou mais tabelas**

**2.5.3.1. Funcionários e a unidade onde trabalham**

```sql
SELECT f.matricula, f.nome, f.cargo, fr.nome_fantasia AS unidade
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
ORDER BY f.matricula;
```

| matricula | nome | cargo | unidade |
|---|---|---|---|
| 1 | Carlos Eduardo Mendes | Gerente de Logística | SIGEFS Matriz & CD Goiás |
| 2 | Mariana Silva Costa | Gerente de Loja | SIGEFS Bueno Prime |
| 3 | Lucas Oliveira Santos | Operador de Caixa | SIGEFS Bueno Prime |
| 4 | Fernanda Rocha Lima | Operadora de Caixa | SIGEFS Aparecida Shopping |
| 5 | Rafael Almeida Souza | Operador de Caixa | SIGEFS Asa Sul |

*(5 linhas)*

**2.5.3.2. Cidades com o nome do estado**

```sql
SELECT c.nome AS cidade, e.sigla AS uf, e.nome AS estado
FROM cidade c
INNER JOIN estado e ON e.sigla = c.id_uf
ORDER BY c.nome;
```

| cidade | uf | estado |
|---|---|---|
| Aparecida de Goiânia | GO | Estado de Goiás |
| Brasília | DF | Distrito Federal |
| Goiânia | GO | Estado de Goiás |
| São Paulo | SP | São Paulo |

*(4 linhas)*

**2.5.3.3. Estoque com a descrição do produto**

```sql
SELECT es.cnpj_franquia, p.descricao, es.quantidade_atual
FROM estoque es
INNER JOIN produto p ON p.codigo_barras = es.codigo_barras
ORDER BY es.cnpj_franquia, p.descricao;
```

| cnpj_franquia | descricao | quantidade_atual |
|---|---|---|
| 11111111000101 | Arroz Tipo 1 Pacote 5kg | 500 |
| 11111111000101 | Feijão Carioca Tipo 1 1kg | 600 |
| 11111111000101 | Leite Integral UHT 1L | 800 |
| 22222222000102 | Arroz Tipo 1 Pacote 5kg | 83 |
| 22222222000102 | Café Torrado e Moído 500g | 60 |
| 22222222000102 | Leite Integral UHT 1L | 140 |
| 33333333000103 | Arroz Tipo 1 Pacote 5kg | 70 |
| 33333333000103 | Detergente Líquido Neutro 500ml | 110 |
| 44444444000104 | Feijão Carioca Tipo 1 1kg | 95 |

*(9 linhas)*

**2.5.3.4. Vendas e o operador de caixa responsável**

```sql
SELECT v.numero_cupom, v.data_hora, v.forma_pagamento, f.nome AS operador
FROM venda v
INNER JOIN funcionario f ON f.matricula = v.matricula_funcionario
ORDER BY v.numero_cupom;
```

| numero_cupom | data_hora | forma_pagamento | operador |
|---|---|---|---|
| 1 | 2026-11-25 10:15:00 | PIX | Lucas Oliveira Santos |
| 2 | 2026-11-25 11:40:00 | CARTAO_CREDITO | Lucas Oliveira Santos |
| 3 | 2026-11-26 16:20:00 | CARTAO_DEBITO | Fernanda Rocha Lima |
| 4 | 2026-11-27 18:05:00 | PIX | Rafael Almeida Souza |

*(4 linhas)*

**2.5.3.5. Resgates de fidelidade com o nome do cliente**

```sql
SELECT r.id_resgate, c.nome AS cliente, r.pontos_utilizados, r.descricao_beneficio
FROM resgate_fidelidade r
INNER JOIN cliente c ON c.cpf_cliente = r.cpf_cliente
ORDER BY r.id_resgate;
```

| id_resgate | cliente | pontos_utilizados | descricao_beneficio |
|---|---|---|---|
| 1 | Ana Paula Ferreira | 100 | Desconto de R$ 10,00 aplicado no cupom #1 |
| 2 | Camila Martins Pereira | 200 | Vale-compras R$ 20,00 |
| 3 | Bruno Henrique Alves | 50 | Brinde Ecobag SIGEFS |

*(3 linhas)*

### **2.5.4. Inner join com mais de 2 tabelas e condições**

**2.5.4.1. Itens de Mercearia vendidos, com a unidade e o subtotal**

```sql
SELECT v.numero_cupom, fr.nome_fantasia AS unidade, p.descricao,
       iv.quantidade, iv.preco_unitario,
       iv.quantidade * iv.preco_unitario AS subtotal
FROM item_venda iv
INNER JOIN venda    v  ON v.numero_cupom   = iv.numero_cupom
INNER JOIN produto  p  ON p.codigo_barras  = iv.codigo_barras
INNER JOIN franquia fr ON fr.cnpj          = v.cnpj_franquia
WHERE p.categoria = 'Mercearia'
ORDER BY v.numero_cupom, p.descricao;
```

| numero_cupom | unidade | descricao | quantidade | preco_unitario | subtotal |
|---|---|---|---|---|---|
| 1 | SIGEFS Bueno Prime | Arroz Tipo 1 Pacote 5kg | 3 | 27.90 | 83.70 |
| 2 | SIGEFS Bueno Prime | Café Torrado e Moído 500g | 2 | 17.50 | 35.00 |
| 3 | SIGEFS Aparecida Shopping | Arroz Tipo 1 Pacote 5kg | 1 | 27.90 | 27.90 |
| 4 | SIGEFS Asa Sul | Feijão Carioca Tipo 1 1kg | 2 | 8.49 | 16.98 |

*(4 linhas)*

**2.5.4.2. Unidades localizadas em Goiás, com cidade e estado**

```sql
SELECT fr.nome_fantasia, fr.tipo, c.nome AS cidade, e.nome AS estado
FROM franquia fr
INNER JOIN cidade c ON c.id_cidade = fr.id_cidade
INNER JOIN estado e ON e.sigla     = c.id_uf
WHERE e.sigla = 'GO'
ORDER BY fr.nome_fantasia;
```

| nome_fantasia | tipo | cidade | estado |
|---|---|---|---|
| SIGEFS Aparecida Shopping | FRANQUEADA | Aparecida de Goiânia | Estado de Goiás |
| SIGEFS Bueno Prime | FRANQUEADA | Goiânia | Estado de Goiás |
| SIGEFS Matriz & CD Goiás | MATRIZ | Goiânia | Estado de Goiás |

*(3 linhas)*

**2.5.4.3. Itens dos pedidos recebidos a partir de 15/11/2026**

```sql
SELECT pc.numero_pedido, fo.razao_social AS fornecedor, p.descricao,
       ipc.quantidade_solicitada, ipc.preco_unitario_compra,
       pc.data_recebimento
FROM pedido_compra pc
INNER JOIN fornecedor         fo  ON fo.cnpj_fornecedor = pc.cnpj_fornecedor
INNER JOIN item_pedido_compra ipc ON ipc.numero_pedido  = pc.numero_pedido
INNER JOIN produto            p   ON p.codigo_barras    = ipc.codigo_barras
WHERE pc.data_recebimento >= '2026-11-15'
ORDER BY pc.numero_pedido, p.descricao;
```

| numero_pedido | fornecedor | descricao | quantidade_solicitada | preco_unitario_compra | data_recebimento |
|---|---|---|---|---|---|
| 2 | Laticínios Vale Verde Ltda | Leite Integral UHT 1L | 500 | 3.40 | 2026-11-20 |
| 3 | Higiene & Limpeza Brasil Ind. | Detergente Líquido Neutro 500ml | 300 | 1.45 | 2026-11-30 |

*(2 linhas)*

**2.5.4.4. Transferências que saíram da Matriz: destino, produto e quantidade**

```sql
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
```

| id_transferencia | data_transferencia | origem | destino | descricao | quantidade_transferida |
|---|---|---|---|---|---|
| 1 | 2026-11-15 09:30:00 | SIGEFS Matriz & CD Goiás | SIGEFS Bueno Prime | Arroz Tipo 1 Pacote 5kg | 50 |
| 1 | 2026-11-15 09:30:00 | SIGEFS Matriz & CD Goiás | SIGEFS Bueno Prime | Leite Integral UHT 1L | 100 |
| 2 | 2026-11-16 14:15:00 | SIGEFS Matriz & CD Goiás | SIGEFS Aparecida Shopping | Arroz Tipo 1 Pacote 5kg | 40 |

*(3 linhas)*

**2.5.4.5. Fornecedores que cobram acima do preço de custo cadastrado do produto**

```sql
SELECT fo.razao_social AS fornecedor, p.descricao,
       p.preco_custo, fp.preco_fornecimento,
       fp.preco_fornecimento - p.preco_custo AS diferenca
FROM fornecedor_produto fp
INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = fp.cnpj_fornecedor
INNER JOIN produto    p  ON p.codigo_barras    = fp.codigo_barras
WHERE fp.preco_fornecimento > p.preco_custo;
```

| fornecedor | descricao | preco_custo | preco_fornecimento | diferenca |
|---|---|---|---|---|
| Bebidas Planalto Distribuidora | Leite Integral UHT 1L | 3.40 | 3.45 | 0.05 |

*(1 linha)*

### **2.5.5. Union com 2 ou mais tabelas**

**2.5.5.1. Agenda telefônica única: telefones de unidades, clientes e fornecedores**

```sql
SELECT 'Unidade' AS tipo_contato, fr.nome_fantasia AS nome, t.numero
FROM telefone t INNER JOIN franquia fr ON fr.cnpj = t.cnpj_franquia
UNION
SELECT 'Cliente', c.nome, t.numero
FROM telefone t INNER JOIN cliente c ON c.cpf_cliente = t.cpf_cliente
UNION
SELECT 'Fornecedor', fo.razao_social, t.numero
FROM telefone t INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = t.cnpj_fornecedor
ORDER BY tipo_contato, nome;
```

| tipo_contato | nome | numero |
|---|---|---|
| Cliente | Ana Paula Ferreira | 62999991111 |
| Cliente | Bruno Henrique Alves | 62988880002 |
| Fornecedor | Alimentos Cerrado S.A. | 1133334444 |
| Unidade | SIGEFS Bueno Prime | 6232002002 |
| Unidade | SIGEFS Matriz & CD Goiás | 6232001001 |

*(5 linhas)*

**2.5.5.2. Cadastro de pessoas jurídicas: unidades da rede e fornecedores**

```sql
SELECT cnpj, nome_fantasia AS nome, 'Unidade da rede' AS papel FROM franquia
UNION
SELECT cnpj_fornecedor, razao_social, 'Fornecedor' FROM fornecedor
ORDER BY papel, nome;
```

| cnpj | nome | papel |
|---|---|---|
| 55555555000155 | Alimentos Cerrado S.A. | Fornecedor |
| 77777777000177 | Bebidas Planalto Distribuidora | Fornecedor |
| 88888888000188 | Higiene & Limpeza Brasil Ind. | Fornecedor |
| 66666666000166 | Laticínios Vale Verde Ltda | Fornecedor |
| 33333333000103 | SIGEFS Aparecida Shopping | Unidade da rede |
| 44444444000104 | SIGEFS Asa Sul | Unidade da rede |
| 22222222000102 | SIGEFS Bueno Prime | Unidade da rede |
| 11111111000101 | SIGEFS Matriz & CD Goiás | Unidade da rede |

*(8 linhas)*

**2.5.5.3. Cadastro de pessoas físicas: funcionários e clientes**

```sql
SELECT cpf, nome, 'Funcionário' AS vinculo FROM funcionario
UNION
SELECT cpf_cliente, nome, 'Cliente' FROM cliente
ORDER BY nome;
```

| cpf | nome | vinculo |
|---|---|---|
| 20000000001 | Ana Paula Ferreira | Cliente |
| 20000000002 | Bruno Henrique Alves | Cliente |
| 20000000003 | Camila Martins Pereira | Cliente |
| 10000000001 | Carlos Eduardo Mendes | Funcionário |
| 20000000004 | Diego Rodrigues Nunes | Cliente |
| 10000000004 | Fernanda Rocha Lima | Funcionário |
| 10000000003 | Lucas Oliveira Santos | Funcionário |
| 10000000002 | Mariana Silva Costa | Funcionário |
| 10000000005 | Rafael Almeida Souza | Funcionário |

*(9 linhas)*

**2.5.5.4. Extrato de movimentações de estoque: compras recebidas, transferências e vendas (UNION ALL)**

```sql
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
```

| data | movimento | codigo_barras | quantidade |
|---|---|---|---|
| 2026-11-13 00:00:00 | Entrada (compra) | 7891000000028 | 400 |
| 2026-11-13 00:00:00 | Entrada (compra) | 7891000000011 | 300 |
| 2026-11-15 09:30:00 | Transferência | 7891000000011 | 50 |
| 2026-11-15 09:30:00 | Transferência | 7891000000035 | 100 |
| 2026-11-16 14:15:00 | Transferência | 7891000000011 | 40 |
| 2026-11-20 00:00:00 | Entrada (compra) | 7891000000035 | 500 |
| 2026-11-22 11:30:00 | Transferência | 7891000000035 | 25 |
| 2026-11-25 10:15:00 | Saída (venda) | 7891000000011 | 3 |
| 2026-11-25 10:15:00 | Saída (venda) | 7891000000035 | 1 |
| 2026-11-25 11:40:00 | Saída (venda) | 7891000000042 | 2 |
| 2026-11-26 16:20:00 | Saída (venda) | 7891000000011 | 1 |
| 2026-11-26 16:20:00 | Saída (venda) | 7891000000059 | 2 |
| 2026-11-27 18:05:00 | Saída (venda) | 7891000000028 | 2 |
| 2026-11-30 00:00:00 | Entrada (compra) | 7891000000059 | 300 |

*(14 linhas)*

**2.5.5.5. Produtos que tiveram alguma movimentação (UNION elimina repetidos)**

```sql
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
```

| codigo_barras | descricao |
|---|---|
| 7891000000011 | Arroz Tipo 1 Pacote 5kg |
| 7891000000042 | Café Torrado e Moído 500g |
| 7891000000059 | Detergente Líquido Neutro 500ml |
| 7891000000028 | Feijão Carioca Tipo 1 1kg |
| 7891000000035 | Leite Integral UHT 1L |

*(5 linhas)*

### **2.5.6. Left join**

**2.5.6.1. Estados e suas cidades (inclui estados sem cidade cadastrada)**

```sql
SELECT e.sigla, e.nome AS estado, c.nome AS cidade
FROM estado e
LEFT JOIN cidade c ON c.id_uf = e.sigla
ORDER BY e.sigla, c.nome;
```

| sigla | estado | cidade |
|---|---|---|
| DF | Distrito Federal | Brasília |
| GO | Estado de Goiás | Aparecida de Goiânia |
| GO | Estado de Goiás | Goiânia |
| MG | Minas Gerais | NULL |
| SP | São Paulo | São Paulo |

*(5 linhas)*

**2.5.6.2. Funcionários e as vendas que registraram (inclui quem não vendeu)**

```sql
SELECT f.matricula, f.nome, f.cargo, v.numero_cupom, v.data_hora
FROM funcionario f
LEFT JOIN venda v ON v.matricula_funcionario = f.matricula
ORDER BY f.matricula, v.numero_cupom;
```

| matricula | nome | cargo | numero_cupom | data_hora |
|---|---|---|---|---|
| 1 | Carlos Eduardo Mendes | Gerente de Logística | NULL | NULL |
| 2 | Mariana Silva Costa | Gerente de Loja | NULL | NULL |
| 3 | Lucas Oliveira Santos | Operador de Caixa | 1 | 2026-11-25 10:15:00 |
| 3 | Lucas Oliveira Santos | Operador de Caixa | 2 | 2026-11-25 11:40:00 |
| 4 | Fernanda Rocha Lima | Operadora de Caixa | 3 | 2026-11-26 16:20:00 |
| 5 | Rafael Almeida Souza | Operador de Caixa | 4 | 2026-11-27 18:05:00 |

*(6 linhas)*

**2.5.6.3. Clientes e seus telefones (inclui clientes sem telefone)**

```sql
SELECT c.nome, c.email, t.numero AS telefone
FROM cliente c
LEFT JOIN telefone t ON t.cpf_cliente = c.cpf_cliente
ORDER BY c.nome;
```

| nome | email | telefone |
|---|---|---|
| Ana Paula Ferreira | ana.ferreira@email.com | 62999991111 |
| Bruno Henrique Alves | bruno.alves@email.com | 62988880002 |
| Camila Martins Pereira | NULL | NULL |
| Diego Rodrigues Nunes | diego.nunes@email.com | NULL |

*(4 linhas)*

**2.5.6.4. Produtos e os pedidos de compra em que aparecem (inclui nunca comprados)**

```sql
SELECT p.descricao, ipc.numero_pedido, ipc.quantidade_solicitada
FROM produto p
LEFT JOIN item_pedido_compra ipc ON ipc.codigo_barras = p.codigo_barras
ORDER BY p.descricao, ipc.numero_pedido;
```

| descricao | numero_pedido | quantidade_solicitada |
|---|---|---|
| Arroz Tipo 1 Pacote 5kg | 1 | 300 |
| Café Torrado e Moído 500g | NULL | NULL |
| Detergente Líquido Neutro 500ml | 3 | 300 |
| Feijão Carioca Tipo 1 1kg | 1 | 400 |
| Leite Integral UHT 1L | 2 | 500 |

*(5 linhas)*

**2.5.6.5. Vendas e o resgate de fidelidade aplicado (inclui vendas sem resgate)**

```sql
SELECT v.numero_cupom, v.data_hora, v.cpf_cliente,
       r.pontos_utilizados, r.descricao_beneficio
FROM venda v
LEFT JOIN resgate_fidelidade r ON r.numero_cupom = v.numero_cupom
ORDER BY v.numero_cupom;
```

| numero_cupom | data_hora | cpf_cliente | pontos_utilizados | descricao_beneficio |
|---|---|---|---|---|
| 1 | 2026-11-25 10:15:00 | 20000000001 | 100 | Desconto de R$ 10,00 aplicado no cupom #1 |
| 2 | 2026-11-25 11:40:00 | 20000000002 | NULL | NULL |
| 3 | 2026-11-26 16:20:00 | 20000000003 | 200 | Vale-compras R$ 20,00 |
| 4 | 2026-11-27 18:05:00 | NULL | NULL | NULL |

*(4 linhas)*

### **2.5.7. Outer join (FULL OUTER JOIN)**

**2.5.7.1. Clientes x vendas: clientes que nunca compraram e vendas sem cliente identificado**

```sql
SELECT c.nome AS cliente, v.numero_cupom, v.data_hora
FROM cliente c
FULL OUTER JOIN venda v ON v.cpf_cliente = c.cpf_cliente
ORDER BY v.numero_cupom, c.nome;
```

| cliente | numero_cupom | data_hora |
|---|---|---|
| Ana Paula Ferreira | 1 | 2026-11-25 10:15:00 |
| Bruno Henrique Alves | 2 | 2026-11-25 11:40:00 |
| Camila Martins Pereira | 3 | 2026-11-26 16:20:00 |
| NULL | 4 | 2026-11-27 18:05:00 |
| Diego Rodrigues Nunes | NULL | NULL |

*(5 linhas)*

**2.5.7.2. Comparação do estoque da Matriz com o da unidade Bueno**

```sql
SELECT COALESCE(m.codigo_barras, b.codigo_barras) AS codigo_barras,
       m.quantidade_atual AS qtd_matriz,
       b.quantidade_atual AS qtd_bueno
FROM (SELECT * FROM estoque WHERE cnpj_franquia = '11111111000101') m
FULL OUTER JOIN
     (SELECT * FROM estoque WHERE cnpj_franquia = '22222222000102') b
  ON b.codigo_barras = m.codigo_barras
ORDER BY codigo_barras;
```

| codigo_barras | qtd_matriz | qtd_bueno |
|---|---|---|
| 7891000000011 | 500 | 83 |
| 7891000000028 | 600 | NULL |
| 7891000000035 | 800 | 140 |
| 7891000000042 | NULL | 60 |

*(4 linhas)*

**2.5.7.3. Unidades como origem x como destino de transferências**

```sql
SELECT COALESCE(o.cnpj, d.cnpj) AS cnpj,
       o.qtd_envios, d.qtd_recebimentos
FROM (SELECT cnpj_origem AS cnpj, COUNT(*) AS qtd_envios
      FROM transferencia GROUP BY cnpj_origem) o
FULL OUTER JOIN
     (SELECT cnpj_destino AS cnpj, COUNT(*) AS qtd_recebimentos
      FROM transferencia GROUP BY cnpj_destino) d
  ON d.cnpj = o.cnpj
ORDER BY cnpj;
```

| cnpj | qtd_envios | qtd_recebimentos |
|---|---|---|
| 11111111000101 | 2 | NULL |
| 22222222000102 | 1 | 1 |
| 33333333000103 | NULL | 2 |

*(3 linhas)*

**2.5.7.4. Unidades com telefone cadastrado x unidades que realizaram vendas**

```sql
SELECT COALESCE(t.cnpj, v.cnpj) AS cnpj,
       t.telefone, v.qtd_vendas
FROM (SELECT cnpj_franquia AS cnpj, numero AS telefone
      FROM telefone WHERE cnpj_franquia IS NOT NULL) t
FULL OUTER JOIN
     (SELECT cnpj_franquia AS cnpj, COUNT(*) AS qtd_vendas
      FROM venda GROUP BY cnpj_franquia) v
  ON v.cnpj = t.cnpj
ORDER BY cnpj;
```

| cnpj | telefone | qtd_vendas |
|---|---|---|
| 11111111000101 | 6232001001 | NULL |
| 22222222000102 | 6232002002 | 2 |
| 33333333000103 | NULL | 1 |
| 44444444000104 | NULL | 1 |

*(4 linhas)*

**2.5.7.5. Quantidade comprada x quantidade vendida por produto**

```sql
SELECT COALESCE(c.codigo_barras, v.codigo_barras) AS codigo_barras,
       c.qtd_comprada, v.qtd_vendida
FROM (SELECT codigo_barras, SUM(quantidade_solicitada) AS qtd_comprada
      FROM item_pedido_compra GROUP BY codigo_barras) c
FULL OUTER JOIN
     (SELECT codigo_barras, SUM(quantidade) AS qtd_vendida
      FROM item_venda GROUP BY codigo_barras) v
  ON v.codigo_barras = c.codigo_barras
ORDER BY codigo_barras;
```

| codigo_barras | qtd_comprada | qtd_vendida |
|---|---|---|
| 7891000000011 | 300 | 4 |
| 7891000000028 | 400 | 2 |
| 7891000000035 | 500 | 1 |
| 7891000000042 | NULL | 2 |
| 7891000000059 | 300 | 2 |

*(5 linhas)*

### **2.5.8. Ordenação com joins**

**2.5.8.1. Funcionários por unidade, do maior para o menor salário**

```sql
SELECT fr.nome_fantasia AS unidade, f.nome, f.cargo, f.salario
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
ORDER BY fr.nome_fantasia ASC, f.salario DESC;
```

| unidade | nome | cargo | salario |
|---|---|---|---|
| SIGEFS Aparecida Shopping | Fernanda Rocha Lima | Operadora de Caixa | 2150.00 |
| SIGEFS Asa Sul | Rafael Almeida Souza | Operador de Caixa | 2310.00 |
| SIGEFS Bueno Prime | Mariana Silva Costa | Gerente de Loja | 5200.00 |
| SIGEFS Bueno Prime | Lucas Oliveira Santos | Operador de Caixa | 2205.00 |
| SIGEFS Matriz & CD Goiás | Carlos Eduardo Mendes | Gerente de Logística | 6500.00 |

*(5 linhas)*

**2.5.8.2. Posições de estoque da maior para a menor quantidade**

```sql
SELECT fr.nome_fantasia AS unidade, p.descricao, es.quantidade_atual
FROM estoque es
INNER JOIN franquia fr ON fr.cnpj          = es.cnpj_franquia
INNER JOIN produto  p  ON p.codigo_barras  = es.codigo_barras
ORDER BY es.quantidade_atual DESC, fr.nome_fantasia;
```

| unidade | descricao | quantidade_atual |
|---|---|---|
| SIGEFS Matriz & CD Goiás | Leite Integral UHT 1L | 800 |
| SIGEFS Matriz & CD Goiás | Feijão Carioca Tipo 1 1kg | 600 |
| SIGEFS Matriz & CD Goiás | Arroz Tipo 1 Pacote 5kg | 500 |
| SIGEFS Bueno Prime | Leite Integral UHT 1L | 140 |
| SIGEFS Aparecida Shopping | Detergente Líquido Neutro 500ml | 110 |
| SIGEFS Asa Sul | Feijão Carioca Tipo 1 1kg | 95 |
| SIGEFS Bueno Prime | Arroz Tipo 1 Pacote 5kg | 83 |
| SIGEFS Aparecida Shopping | Arroz Tipo 1 Pacote 5kg | 70 |
| SIGEFS Bueno Prime | Café Torrado e Moído 500g | 60 |

*(9 linhas)*

**2.5.8.3. Itens vendidos do maior para o menor subtotal**

```sql
SELECT iv.numero_cupom, p.descricao, iv.quantidade, iv.preco_unitario,
       iv.quantidade * iv.preco_unitario AS subtotal
FROM item_venda iv
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
ORDER BY subtotal DESC, iv.numero_cupom;
```

| numero_cupom | descricao | quantidade | preco_unitario | subtotal |
|---|---|---|---|---|
| 1 | Arroz Tipo 1 Pacote 5kg | 3 | 27.90 | 83.70 |
| 2 | Café Torrado e Moído 500g | 2 | 17.50 | 35.00 |
| 3 | Arroz Tipo 1 Pacote 5kg | 1 | 27.90 | 27.90 |
| 4 | Feijão Carioca Tipo 1 1kg | 2 | 8.49 | 16.98 |
| 3 | Detergente Líquido Neutro 500ml | 2 | 2.69 | 5.38 |
| 1 | Leite Integral UHT 1L | 1 | 5.29 | 5.29 |

*(6 linhas)*

**2.5.8.4. Vendas da mais recente para a mais antiga, com unidade e operador**

```sql
SELECT v.numero_cupom, v.data_hora, fr.nome_fantasia AS unidade,
       f.nome AS operador, v.forma_pagamento
FROM venda v
INNER JOIN franquia    fr ON fr.cnpj      = v.cnpj_franquia
INNER JOIN funcionario f  ON f.matricula  = v.matricula_funcionario
ORDER BY v.data_hora DESC;
```

| numero_cupom | data_hora | unidade | operador | forma_pagamento |
|---|---|---|---|---|
| 4 | 2026-11-27 18:05:00 | SIGEFS Asa Sul | Rafael Almeida Souza | PIX |
| 3 | 2026-11-26 16:20:00 | SIGEFS Aparecida Shopping | Fernanda Rocha Lima | CARTAO_DEBITO |
| 2 | 2026-11-25 11:40:00 | SIGEFS Bueno Prime | Lucas Oliveira Santos | CARTAO_CREDITO |
| 1 | 2026-11-25 10:15:00 | SIGEFS Bueno Prime | Lucas Oliveira Santos | PIX |

*(4 linhas)*

**2.5.8.5. Cotação de fornecedores por produto, do mais barato para o mais caro**

```sql
SELECT p.descricao, fo.razao_social AS fornecedor,
       fp.preco_fornecimento, fo.prazo_entrega_dias
FROM fornecedor_produto fp
INNER JOIN fornecedor fo ON fo.cnpj_fornecedor = fp.cnpj_fornecedor
INNER JOIN produto    p  ON p.codigo_barras    = fp.codigo_barras
ORDER BY p.descricao, fp.preco_fornecimento ASC;
```

| descricao | fornecedor | preco_fornecimento | prazo_entrega_dias |
|---|---|---|---|
| Arroz Tipo 1 Pacote 5kg | Alimentos Cerrado S.A. | 19.50 | 3 |
| Café Torrado e Moído 500g | Alimentos Cerrado S.A. | 11.80 | 3 |
| Detergente Líquido Neutro 500ml | Higiene & Limpeza Brasil Ind. | 1.45 | 7 |
| Feijão Carioca Tipo 1 1kg | Alimentos Cerrado S.A. | 5.20 | 3 |
| Leite Integral UHT 1L | Laticínios Vale Verde Ltda | 3.40 | 2 |
| Leite Integral UHT 1L | Bebidas Planalto Distribuidora | 3.45 | 4 |

*(6 linhas)*

### **2.5.9. Agrupamento com condições**

**2.5.9.1. Faturamento por unidade apenas das vendas com cliente identificado**

```sql
SELECT v.cnpj_franquia,
       COUNT(DISTINCT v.numero_cupom)        AS qtd_vendas,
       SUM(iv.quantidade * iv.preco_unitario) AS faturamento
FROM venda v
INNER JOIN item_venda iv ON iv.numero_cupom = v.numero_cupom
WHERE v.cpf_cliente IS NOT NULL
GROUP BY v.cnpj_franquia;
```

| cnpj_franquia | qtd_vendas | faturamento |
|---|---|---|
| 22222222000102 | 2 | 123.99 |
| 33333333000103 | 1 | 33.28 |

*(2 linhas)*

**2.5.9.2. Estoque de cada produto somando apenas as unidades franqueadas**

```sql
SELECT es.codigo_barras,
       COUNT(*)                AS qtd_unidades,
       SUM(es.quantidade_atual) AS total_em_loja,
       MIN(es.quantidade_atual) AS menor_estoque,
       MAX(es.quantidade_atual) AS maior_estoque
FROM estoque es
INNER JOIN franquia fr ON fr.cnpj = es.cnpj_franquia
WHERE fr.tipo = 'FRANQUEADA'
GROUP BY es.codigo_barras;
```

| codigo_barras | qtd_unidades | total_em_loja | menor_estoque | maior_estoque |
|---|---|---|---|---|
| 7891000000011 | 2 | 153 | 70 | 83 |
| 7891000000028 | 1 | 95 | 95 | 95 |
| 7891000000035 | 1 | 140 | 140 | 140 |
| 7891000000042 | 1 | 60 | 60 | 60 |
| 7891000000059 | 1 | 110 | 110 | 110 |

*(5 linhas)*

**2.5.9.3. Folha de pagamento por cidade, considerando só unidades de Goiás**

```sql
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
```

| cidade | qtd_funcionarios | folha_total | salario_medio | menor_salario | maior_salario |
|---|---|---|---|---|---|
| Aparecida de Goiânia | 1 | 2150.00 | 2150.00 | 2150.00 | 2150.00 |
| Goiânia | 3 | 13905.00 | 4635.00 | 2205.00 | 6500.00 |

*(2 linhas)*

**2.5.9.4. Unidades vendidas por categoria em pagamentos com cartão**

```sql
SELECT p.categoria,
       SUM(iv.quantidade)                     AS unidades_vendidas,
       SUM(iv.quantidade * iv.preco_unitario) AS valor_vendido
FROM item_venda iv
INNER JOIN venda   v ON v.numero_cupom  = iv.numero_cupom
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
WHERE v.forma_pagamento IN ('CARTAO_CREDITO', 'CARTAO_DEBITO')
GROUP BY p.categoria;
```

| categoria | unidades_vendidas | valor_vendido |
|---|---|---|
| Limpeza | 2 | 5.38 |
| Mercearia | 3 | 62.90 |

*(2 linhas)*

**2.5.9.5. Quantidade distribuída pela Matriz por produto (só transferências saídas da Matriz)**

```sql
SELECT it.codigo_barras,
       COUNT(*)                     AS qtd_envios,
       SUM(it.quantidade_transferida) AS total_distribuido
FROM transferencia t
INNER JOIN item_transferencia it ON it.id_transferencia = t.id_transferencia
INNER JOIN franquia           fr ON fr.cnpj             = t.cnpj_origem
WHERE fr.tipo = 'MATRIZ'
GROUP BY it.codigo_barras;
```

| codigo_barras | qtd_envios | total_distribuido |
|---|---|---|
| 7891000000011 | 2 | 90 |
| 7891000000035 | 1 | 100 |

*(2 linhas)*

### **2.5.10. Ordenação com agrupamento e condições do agrupamento (HAVING)**

**2.5.10.1. Unidades com faturamento acima de R$ 30,00, da maior para a menor**

```sql
SELECT fr.nome_fantasia AS unidade,
       SUM(iv.quantidade * iv.preco_unitario) AS faturamento
FROM venda v
INNER JOIN item_venda iv ON iv.numero_cupom = v.numero_cupom
INNER JOIN franquia   fr ON fr.cnpj         = v.cnpj_franquia
GROUP BY fr.cnpj, fr.nome_fantasia
HAVING SUM(iv.quantidade * iv.preco_unitario) > 30
ORDER BY faturamento DESC;
```

| unidade | faturamento |
|---|---|
| SIGEFS Bueno Prime | 123.99 |
| SIGEFS Aparecida Shopping | 33.28 |

*(2 linhas)*

**2.5.10.2. Produtos com 2 ou mais unidades vendidas, dos mais vendidos para os menos**

```sql
SELECT p.descricao, SUM(iv.quantidade) AS unidades_vendidas
FROM item_venda iv
INNER JOIN produto p ON p.codigo_barras = iv.codigo_barras
GROUP BY p.codigo_barras, p.descricao
HAVING SUM(iv.quantidade) >= 2
ORDER BY unidades_vendidas DESC, p.descricao;
```

| descricao | unidades_vendidas |
|---|---|
| Arroz Tipo 1 Pacote 5kg | 4 |
| Café Torrado e Moído 500g | 2 |
| Detergente Líquido Neutro 500ml | 2 |
| Feijão Carioca Tipo 1 1kg | 2 |

*(4 linhas)*

**2.5.10.3. Categorias com mais de 500 itens em estoque na rede**

```sql
SELECT p.categoria, SUM(es.quantidade_atual) AS total_estoque
FROM estoque es
INNER JOIN produto p ON p.codigo_barras = es.codigo_barras
GROUP BY p.categoria
HAVING SUM(es.quantidade_atual) > 500
ORDER BY total_estoque DESC;
```

| categoria | total_estoque |
|---|---|
| Mercearia | 1408 |
| Laticínios | 940 |

*(2 linhas)*

**2.5.10.4. Clientes que já resgataram 100 pontos ou mais**

```sql
SELECT c.nome, COUNT(*) AS qtd_resgates, SUM(r.pontos_utilizados) AS pontos_resgatados
FROM resgate_fidelidade r
INNER JOIN cliente c ON c.cpf_cliente = r.cpf_cliente
GROUP BY c.cpf_cliente, c.nome
HAVING SUM(r.pontos_utilizados) >= 100
ORDER BY pontos_resgatados DESC;
```

| nome | qtd_resgates | pontos_resgatados |
|---|---|---|
| Camila Martins Pereira | 1 | 200 |
| Ana Paula Ferreira | 1 | 100 |

*(2 linhas)*

**2.5.10.5. Unidades com salário médio acima de R$ 2.200,00**

```sql
SELECT fr.nome_fantasia AS unidade,
       COUNT(*)                AS qtd_funcionarios,
       ROUND(AVG(f.salario), 2) AS salario_medio
FROM funcionario f
INNER JOIN franquia fr ON fr.cnpj = f.cnpj_franquia
GROUP BY fr.cnpj, fr.nome_fantasia
HAVING AVG(f.salario) > 2200
ORDER BY salario_medio DESC;
```

| unidade | qtd_funcionarios | salario_medio |
|---|---|---|
| SIGEFS Matriz & CD Goiás | 1 | 6500.00 |
| SIGEFS Bueno Prime | 2 | 3702.50 |
| SIGEFS Asa Sul | 1 | 2310.00 |

*(3 linhas)*
