-- =====================================================================
-- SIGEFS - Tópico 2.1: Criação das tabelas com toda a estrutura
--
-- Fonte: Projeto Lógico Relacional (mapeamento, DER relacional e
-- dicionário de dados). Nomes, tipos, tamanhos e restrições seguem
-- exatamente o dicionário de dados.
-- =====================================================================

-- ==========================================
-- LIMPEZA DE TABELAS (DROP EM ORDEM REVERSA)
-- ==========================================
DROP TABLE IF EXISTS item_transferencia CASCADE;
DROP TABLE IF EXISTS transferencia CASCADE;
DROP TABLE IF EXISTS item_pedido_compra CASCADE;
DROP TABLE IF EXISTS pedido_compra CASCADE;
DROP TABLE IF EXISTS resgate_fidelidade CASCADE;
DROP TABLE IF EXISTS item_venda CASCADE;
DROP TABLE IF EXISTS venda CASCADE;
DROP TABLE IF EXISTS telefone CASCADE;
DROP TABLE IF EXISTS fornecedor_produto CASCADE;
DROP TABLE IF EXISTS estoque CASCADE;
DROP TABLE IF EXISTS produto CASCADE;
DROP TABLE IF EXISTS fornecedor CASCADE;
DROP TABLE IF EXISTS cliente CASCADE;
DROP TABLE IF EXISTS funcionario CASCADE;
DROP TABLE IF EXISTS franquia CASCADE;
DROP TABLE IF EXISTS cidade CASCADE;
DROP TABLE IF EXISTS estado CASCADE;

-- ==========================================
-- CRIAÇÃO DAS TABELAS
-- ==========================================

-- 3.1 ESTADO
CREATE TABLE estado (
    sigla CHAR(2) PRIMARY KEY,
    nome VARCHAR(30) NOT NULL UNIQUE
);

-- 3.2 CIDADE
CREATE TABLE cidade (
    id_cidade SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    id_uf CHAR(2) NOT NULL
);

CREATE UNIQUE INDEX uq_cidade_nome_uf ON cidade(nome, id_uf);

-- 3.3 FRANQUIA (inclui a Matriz)
CREATE TABLE franquia (
    cnpj CHAR(14) PRIMARY KEY,
    nome_fantasia VARCHAR(100) NOT NULL,
    tipo VARCHAR(15) NOT NULL CHECK (tipo IN ('MATRIZ', 'FRANQUEADA')),
    rua VARCHAR(120) NOT NULL,
    numero VARCHAR(15) NOT NULL,
    bairro VARCHAR(80) NOT NULL,
    id_cidade INT NOT NULL
);

-- 3.4 FUNCIONARIO
CREATE TABLE funcionario (
    matricula SERIAL PRIMARY KEY,
    cpf CHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(120) NOT NULL,
    cargo VARCHAR(60) NOT NULL,
    salario NUMERIC(10,2) NOT NULL CHECK (salario > 0),
    escala_trabalho VARCHAR(40) NOT NULL,
    data_admissao DATE NOT NULL,
    cnpj_franquia CHAR(14) NOT NULL
);

-- 3.5 CLIENTE
CREATE TABLE cliente (
    cpf_cliente CHAR(11) PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(120) UNIQUE,
    pontos_fidelidade INT NOT NULL DEFAULT 0 CHECK (pontos_fidelidade >= 0)
);

-- 3.6 FORNECEDOR
CREATE TABLE fornecedor (
    cnpj_fornecedor CHAR(14) PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL UNIQUE,
    nome_contato VARCHAR(100) NOT NULL,
    prazo_entrega_dias INT NOT NULL CHECK (prazo_entrega_dias > 0)
);

-- 3.7 PRODUTO
CREATE TABLE produto (
    codigo_barras VARCHAR(14) PRIMARY KEY,
    descricao VARCHAR(150) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    preco_custo NUMERIC(10,2) NOT NULL CHECK (preco_custo >= 0),
    preco_venda NUMERIC(10,2) NOT NULL CHECK (preco_venda > 0)
);

-- 3.8 ESTOQUE (associativa FRANQUIA x PRODUTO)
CREATE TABLE estoque (
    cnpj_franquia CHAR(14) NOT NULL,
    codigo_barras VARCHAR(14) NOT NULL,
    quantidade_atual INT NOT NULL DEFAULT 0 CHECK (quantidade_atual >= 0),
    PRIMARY KEY (cnpj_franquia, codigo_barras)
);

-- 3.9 FORNECEDOR_PRODUTO (associativa FORNECEDOR x PRODUTO)
CREATE TABLE fornecedor_produto (
    cnpj_fornecedor CHAR(14) NOT NULL,
    codigo_barras VARCHAR(14) NOT NULL,
    preco_fornecimento NUMERIC(10,2) NOT NULL CHECK (preco_fornecimento > 0),
    PRIMARY KEY (cnpj_fornecedor, codigo_barras)
);

-- 3.10 TELEFONE (arco exclusivo: cada telefone pertence a exatamente um dono)
CREATE TABLE telefone (
    id_telefone SERIAL PRIMARY KEY,
    numero VARCHAR(15) NOT NULL,
    cnpj_franquia CHAR(14),
    cpf_cliente CHAR(11),
    cnpj_fornecedor CHAR(14),
    CONSTRAINT chk_telefone_dono CHECK (num_nonnulls(cnpj_franquia, cpf_cliente, cnpj_fornecedor) = 1)
);

-- 3.11 VENDA
CREATE TABLE venda (
    numero_cupom SERIAL PRIMARY KEY,
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total NUMERIC(10,2) NOT NULL CHECK (valor_total >= 0),
    forma_pagamento VARCHAR(30) NOT NULL CHECK (forma_pagamento IN ('DINHEIRO', 'PIX', 'CARTAO_CREDITO', 'CARTAO_DEBITO')),
    cnpj_franquia CHAR(14) NOT NULL,
    matricula_funcionario INT NOT NULL,
    cpf_cliente CHAR(11)
);

-- 3.12 ITEM_VENDA (associativa VENDA x PRODUTO)
CREATE TABLE item_venda (
    numero_cupom INT NOT NULL,
    codigo_barras VARCHAR(14) NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario > 0),
    PRIMARY KEY (numero_cupom, codigo_barras)
);

-- 3.13 RESGATE_FIDELIDADE
CREATE TABLE resgate_fidelidade (
    id_resgate SERIAL PRIMARY KEY,
    data_resgate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    pontos_utilizados INT NOT NULL CHECK (pontos_utilizados > 0),
    descricao_beneficio VARCHAR(100) NOT NULL,
    cpf_cliente CHAR(11) NOT NULL,
    numero_cupom INT
);

-- 3.14 PEDIDO_COMPRA
CREATE TABLE pedido_compra (
    numero_pedido SERIAL PRIMARY KEY,
    data_pedido DATE NOT NULL DEFAULT CURRENT_DATE,
    data_recebimento DATE,
    status VARCHAR(20) NOT NULL CHECK (status IN ('PENDENTE', 'RECEBIDO', 'CANCELADO')),
    cnpj_matriz CHAR(14) NOT NULL,
    cnpj_fornecedor CHAR(14) NOT NULL
);

-- 3.15 ITEM_PEDIDO_COMPRA (associativa PEDIDO_COMPRA x PRODUTO)
CREATE TABLE item_pedido_compra (
    numero_pedido INT NOT NULL,
    codigo_barras VARCHAR(14) NOT NULL,
    quantidade_solicitada INT NOT NULL CHECK (quantidade_solicitada > 0),
    preco_unitario_compra NUMERIC(10,2) NOT NULL CHECK (preco_unitario_compra > 0),
    PRIMARY KEY (numero_pedido, codigo_barras)
);

-- 3.16 TRANSFERENCIA
CREATE TABLE transferencia (
    id_transferencia SERIAL PRIMARY KEY,
    data_transferencia TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cnpj_origem CHAR(14) NOT NULL,
    cnpj_destino CHAR(14) NOT NULL,
    CONSTRAINT chk_origem_destino CHECK (cnpj_destino <> cnpj_origem)
);

-- 3.17 ITEM_TRANSFERENCIA (associativa TRANSFERENCIA x PRODUTO)
CREATE TABLE item_transferencia (
    id_transferencia INT NOT NULL,
    codigo_barras VARCHAR(14) NOT NULL,
    quantidade_transferida INT NOT NULL CHECK (quantidade_transferida > 0),
    PRIMARY KEY (id_transferencia, codigo_barras)
);

-- ==========================================
-- CHAVES ESTRANGEIRAS
-- ==========================================
ALTER TABLE cidade ADD CONSTRAINT fk_cidade_estado FOREIGN KEY (id_uf) REFERENCES estado(sigla) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE franquia ADD CONSTRAINT fk_franquia_cidade FOREIGN KEY (id_cidade) REFERENCES cidade(id_cidade) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE funcionario ADD CONSTRAINT fk_funcionario_franquia FOREIGN KEY (cnpj_franquia) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE estoque ADD CONSTRAINT fk_estoque_franquia FOREIGN KEY (cnpj_franquia) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE estoque ADD CONSTRAINT fk_estoque_produto FOREIGN KEY (codigo_barras) REFERENCES produto(codigo_barras) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE fornecedor_produto ADD CONSTRAINT fk_fp_fornecedor FOREIGN KEY (cnpj_fornecedor) REFERENCES fornecedor(cnpj_fornecedor) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE fornecedor_produto ADD CONSTRAINT fk_fp_produto FOREIGN KEY (codigo_barras) REFERENCES produto(codigo_barras) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE telefone ADD CONSTRAINT fk_telefone_franquia FOREIGN KEY (cnpj_franquia) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE telefone ADD CONSTRAINT fk_telefone_cliente FOREIGN KEY (cpf_cliente) REFERENCES cliente(cpf_cliente) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE telefone ADD CONSTRAINT fk_telefone_fornecedor FOREIGN KEY (cnpj_fornecedor) REFERENCES fornecedor(cnpj_fornecedor) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE venda ADD CONSTRAINT fk_venda_franquia FOREIGN KEY (cnpj_franquia) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE venda ADD CONSTRAINT fk_venda_funcionario FOREIGN KEY (matricula_funcionario) REFERENCES funcionario(matricula) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE venda ADD CONSTRAINT fk_venda_cliente FOREIGN KEY (cpf_cliente) REFERENCES cliente(cpf_cliente) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_venda ADD CONSTRAINT fk_iv_venda FOREIGN KEY (numero_cupom) REFERENCES venda(numero_cupom) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_venda ADD CONSTRAINT fk_iv_produto FOREIGN KEY (codigo_barras) REFERENCES produto(codigo_barras) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE resgate_fidelidade ADD CONSTRAINT fk_resgate_cliente FOREIGN KEY (cpf_cliente) REFERENCES cliente(cpf_cliente) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE resgate_fidelidade ADD CONSTRAINT fk_resgate_venda FOREIGN KEY (numero_cupom) REFERENCES venda(numero_cupom) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE pedido_compra ADD CONSTRAINT fk_pedido_matriz FOREIGN KEY (cnpj_matriz) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE pedido_compra ADD CONSTRAINT fk_pedido_fornecedor FOREIGN KEY (cnpj_fornecedor) REFERENCES fornecedor(cnpj_fornecedor) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_pedido_compra ADD CONSTRAINT fk_ipc_pedido FOREIGN KEY (numero_pedido) REFERENCES pedido_compra(numero_pedido) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_pedido_compra ADD CONSTRAINT fk_ipc_produto FOREIGN KEY (codigo_barras) REFERENCES produto(codigo_barras) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE transferencia ADD CONSTRAINT fk_transf_origem FOREIGN KEY (cnpj_origem) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE transferencia ADD CONSTRAINT fk_transf_destino FOREIGN KEY (cnpj_destino) REFERENCES franquia(cnpj) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_transferencia ADD CONSTRAINT fk_it_transferencia FOREIGN KEY (id_transferencia) REFERENCES transferencia(id_transferencia) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE item_transferencia ADD CONSTRAINT fk_it_produto FOREIGN KEY (codigo_barras) REFERENCES produto(codigo_barras) DEFERRABLE INITIALLY IMMEDIATE;

-- ==========================================
-- FUNÇÃO E TRIGGER: VALIDAÇÃO DE MATRIZ
-- (dicionário 3.14: cnpj_matriz deve ter tipo = 'MATRIZ', garantido por trigger)
-- ==========================================
CREATE OR REPLACE FUNCTION fn_validar_cnpj_matriz()
RETURNS TRIGGER AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM franquia
        WHERE cnpj = NEW.cnpj_matriz AND tipo = 'MATRIZ'
    ) THEN
        RAISE EXCEPTION 'Apenas unidades do tipo MATRIZ podem emitir pedidos de compra.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_cnpj_matriz
BEFORE INSERT OR UPDATE ON pedido_compra
FOR EACH ROW EXECUTE FUNCTION fn_validar_cnpj_matriz();

-- ==========================================
-- COMENTÁRIOS DE DOCUMENTAÇÃO
-- ==========================================
COMMENT ON TABLE franquia IS 'Armazena as informações das matrizes e unidades franqueadas do SIGEFS.';
COMMENT ON COLUMN franquia.tipo IS 'Indica se a franquia é MATRIZ ou FRANQUEADA.';
COMMENT ON TABLE pedido_compra IS 'Registra os pedidos de compra realizados exclusivamente pela Matriz junto aos fornecedores.';
COMMENT ON TABLE transferencia IS 'Movimentação de produtos entre diferentes unidades da rede de franquias.';
