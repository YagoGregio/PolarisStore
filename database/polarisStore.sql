
-- =========================================
-- BANCO DE DADOS POLARIS STORE
-- =========================================

CREATE DATABASE IF NOT EXISTS polarisStore
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE polarisStore;


-- =========================================
-- 1. TABELA CLIENTES
-- =========================================

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (email)
);


-- =========================================
-- 2. TABELA ENDERECOS
-- =========================================

CREATE TABLE IF NOT EXISTS enderecos (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    cep VARCHAR(10) NOT NULL,
    rua VARCHAR(150) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado VARCHAR(2) NOT NULL,

    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);


-- =========================================
-- 3. TABELA CATEGORIAS
-- =========================================

CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);


-- =========================================
-- 4. TABELA PRODUTOS
-- =========================================

CREATE TABLE IF NOT EXISTS produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    imagem_url VARCHAR(500),
    ativo BOOLEAN DEFAULT TRUE,

    FOREIGN KEY (id_categoria)
    REFERENCES categorias(id_categoria)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);


-- =========================================
-- 5. TABELA VARIACOES
-- =========================================

CREATE TABLE IF NOT EXISTS variacoes (
    id_variacao INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    tamanho VARCHAR(50),
    cor VARCHAR(50),
    estoque INT NOT NULL DEFAULT 0,

    FOREIGN KEY (id_produto)
    REFERENCES produtos(id_produto)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);


-- =========================================
-- 6. TABELA PEDIDOS
-- =========================================

CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_endereco INT NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pendente',
    forma_pagamento VARCHAR(50) NOT NULL,
    frete DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    FOREIGN KEY (id_endereco)
    REFERENCES enderecos(id_endereco)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);


-- =========================================
-- 7. TABELA ITENS_PEDIDO
-- =========================================

CREATE TABLE IF NOT EXISTS itens_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_variacao INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (id_pedido)
    REFERENCES pedidos(id_pedido)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    FOREIGN KEY (id_variacao)
    REFERENCES variacoes(id_variacao)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);


-- =========================================
-- INSERT INTO - CADASTRAR DADOS
-- =========================================


-- CLIENTES

INSERT INTO clientes
(nome, email, senha, telefone)
VALUES
('Samuel Henrique', 'samuel@email.com', 'hash_da_senha_1', '19999990001'),
('Pedro Thiago', 'pedro@email.com', 'hash_da_senha_2', '19999990002'),
('Yago Gregio', 'yago@email.com', 'hash_da_senha_3', '19999990003');


-- ENDERECOS

INSERT INTO enderecos
(id_cliente, cep, rua, numero, complemento, bairro, cidade, estado)
VALUES
(1, '13910000', 'Rua das Flores', '100', 'Casa', 'Centro', 'Jaguariúna', 'SP'),
(2, '13010000', 'Rua Central', '200', 'Apto 10', 'Centro', 'Campinas', 'SP'),
(3, '13800000', 'Rua Brasil', '300', NULL, 'Centro', 'Mogi Mirim', 'SP');


-- CATEGORIAS

INSERT INTO categorias (nome)
VALUES
('Eletrônicos'),
('Informática'),
('Acessórios'),
('Roupas');


-- PRODUTOS

INSERT INTO produtos
(id_categoria, nome, descricao, preco, imagem_url, ativo)
VALUES
(1, 'Smartphone', 'Celular de última geração', 2500.00, 'smartphone.jpg', TRUE),
(2, 'Notebook', 'Notebook para trabalho e estudos', 3500.00, 'notebook.jpg', TRUE),
(3, 'Fone Bluetooth', 'Fone sem fio', 150.00, 'fone.jpg', TRUE),
(4, 'Camiseta', 'Camiseta básica', 79.90, 'camiseta.jpg', TRUE);


-- VARIACOES

INSERT INTO variacoes
(id_produto, tamanho, cor, estoque)
VALUES
(1, NULL, 'Preto', 20),
(1, NULL, 'Azul', 15),
(2, NULL, 'Prata', 10),
(3, NULL, 'Branco', 30),
(4, 'M', 'Preto', 50),
(4, 'G', 'Azul', 25);


-- PEDIDOS

INSERT INTO pedidos
(id_cliente, id_endereco, status, forma_pagamento, frete, total)
VALUES
(1, 1, 'Pendente', 'Pix', 15.00, 2665.00),
(2, 2, 'Aprovado', 'Cartão de Crédito', 20.00, 3520.00),
(3, 3, 'Enviado', 'Boleto', 10.00, 160.00);


-- ITENS_PEDIDO

INSERT INTO itens_pedido
(id_pedido, id_variacao, quantidade, preco_unitario)
VALUES
(1, 1, 1, 2500.00),
(1, 4, 1, 150.00),
(2, 3, 1, 3500.00),
(3, 5, 1, 79.90),
(3, 4, 1, 150.00);


-- =========================================
-- SELECT - CONSULTAR DADOS
-- =========================================


-- CONSULTAR CLIENTES

SELECT * FROM clientes;


-- CONSULTAR ENDERECOS

SELECT * FROM enderecos;


-- CONSULTAR CATEGORIAS

SELECT * FROM categorias;


-- CONSULTAR PRODUTOS

SELECT * FROM produtos;


-- CONSULTAR VARIACOES

SELECT * FROM variacoes;


-- CONSULTAR PEDIDOS

SELECT * FROM pedidos;


-- CONSULTAR ITENS DOS PEDIDOS

SELECT * FROM itens_pedido;


-- =========================================
-- SELECT COM JOIN
-- CONSULTAR CLIENTES E SEUS ENDERECOS
-- =========================================

SELECT
    clientes.nome,
    clientes.email,
    enderecos.cep,
    enderecos.rua,
    enderecos.numero,
    enderecos.bairro,
    enderecos.cidade,
    enderecos.estado
FROM clientes
INNER JOIN enderecos
ON clientes.id_cliente = enderecos.id_cliente;


-- =========================================
-- CONSULTAR PRODUTOS E CATEGORIAS
-- =========================================

SELECT
    produtos.id_produto,
    produtos.nome AS produto,
    categorias.nome AS categoria,
    produtos.preco,
    produtos.ativo
FROM produtos
INNER JOIN categorias
ON produtos.id_categoria = categorias.id_categoria;


-- =========================================
-- CONSULTAR PRODUTOS E VARIACOES
-- =========================================

SELECT
    produtos.nome AS produto,
    variacoes.id_variacao,
    variacoes.tamanho,
    variacoes.cor,
    variacoes.estoque
FROM produtos
INNER JOIN variacoes
ON produtos.id_produto = variacoes.id_produto;


-- =========================================
-- CONSULTAR PEDIDOS E CLIENTES
-- =========================================

SELECT
    pedidos.id_pedido,
    clientes.nome AS cliente,
    pedidos.status,
    pedidos.forma_pagamento,
    pedidos.frete,
    pedidos.total,
    pedidos.criado_em
FROM pedidos
INNER JOIN clientes
ON pedidos.id_cliente = clientes.id_cliente;


-- =========================================
-- CONSULTAR PEDIDOS COMPLETOS
-- =========================================

SELECT
    pedidos.id_pedido,
    clientes.nome AS cliente,
    produtos.nome AS produto,
    variacoes.cor,
    variacoes.tamanho,
    itens_pedido.quantidade,
    itens_pedido.preco_unitario,
    pedidos.status,
    pedidos.total
FROM pedidos

INNER JOIN clientes
ON pedidos.id_cliente = clientes.id_cliente

INNER JOIN itens_pedido
ON pedidos.id_pedido = itens_pedido.id_pedido

INNER JOIN variacoes
ON itens_pedido.id_variacao = variacoes.id_variacao

INNER JOIN produtos
ON variacoes.id_produto = produtos.id_produto;


-- =========================================
-- CONSULTAR ESTRUTURA DAS TABELAS
-- =========================================

SHOW TABLES;

DESCRIBE clientes;
DESCRIBE enderecos;
DESCRIBE categorias;
DESCRIBE produtos;
DESCRIBE variacoes;
DESCRIBE pedidos;
DESCRIBE itens_pedido;

-- =========================================
-- FIM DO SCRIPT POLARIS STORE
-- =========================================
