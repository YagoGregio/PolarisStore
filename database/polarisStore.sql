DROP DATABASE IF EXISTS polarisStore;
CREATE DATABASE polarisStore;
USE polarisStore;

-- TABELAS --

CREATE TABLE clientes(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    id_endereco INT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enderecos(
    id_endereco INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_pedido INT NULL,
    cep VARCHAR(10) NOT NULL,
    rua VARCHAR(100) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE categorias(
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE cores(
    id_cor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE tamanhos(
    id_tamanho INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE produtos(
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL UNIQUE,
    id_cor INT NOT NULL,
    id_tamanho INT NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL,
    imagem_url VARCHAR(255),
    ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),
    FOREIGN KEY (id_cor) REFERENCES cores(id_cor),
    FOREIGN KEY (id_tamanho) REFERENCES tamanhos(id_tamanho)
);

CREATE TABLE formas_pagamento(
    id_forma_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE pedidos(
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_forma_pagamento INT NOT NULL,
    id_endereco INT NOT NULL,
    id_cliente INT NOT NULL,
    status ENUM('Pendente', 'Processando', 'Enviado', 'Entregue', 'Cancelado') DEFAULT 'Pendente',
    forma_pagamento VARCHAR(50),
    frete DECIMAL(10, 2) NOT NULL DEFAULT 0,
    total DECIMAL(10, 2) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_forma_pagamento) REFERENCES formas_pagamento(id_forma_pagamento),
    FOREIGN KEY (id_endereco) REFERENCES enderecos(id_endereco),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE itens_pedido(
    id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    id_pedido INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
);

-- FKs circulares (adicionadas depois que as duas tabelas existem) --

ALTER TABLE clientes
    ADD FOREIGN KEY (id_endereco) REFERENCES enderecos(id_endereco);

ALTER TABLE enderecos
    ADD FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido);

-- INSERT --

INSERT INTO clientes (nome, email, senha, telefone) VALUES
('Ana Silva', 'ana@gmail.com', '123456', '(11) 99999-1111'),
('João Santos', 'joao@gmail.com', '123456', '(11) 98888-2222'),
('Maria Oliveira', 'maria@gmail.com', '123456', '(21) 97777-3333'),
('Pedro Costa', 'pedro@gmail.com', '123456', '(31) 96666-4444'),
('Lucas Ferreira', 'lucas@gmail.com', '123456', '(41) 95555-5555');

INSERT INTO enderecos
(id_cliente, cep, rua, numero, complemento, bairro, cidade, estado) VALUES
(1, '01001-000', 'Rua das Flores', '100', 'Apto 12', 'Centro', 'São Paulo', 'SP'),
(2, '20040-002', 'Rua do Ouvidor', '250', NULL, 'Centro', 'Rio de Janeiro', 'RJ'),
(3, '30130-110', 'Rua da Bahia', '350', 'Casa', 'Centro', 'Belo Horizonte', 'MG'),
(4, '80010-000', 'Rua XV de Novembro', '500', NULL, 'Centro', 'Curitiba', 'PR'),
(5, '40020-000', 'Avenida Sete', '700', 'Apto 5', 'Centro', 'Salvador', 'BA');

-- endereço principal de cada cliente
UPDATE clientes SET id_endereco = id_cliente;

INSERT INTO categorias (nome) VALUES
('Camisetas'),
('Calças'),
('Vestidos'),
('Calçados'),
('Acessórios');

INSERT INTO cores (nome) VALUES
('Preto'),
('Branco'),
('Azul'),
('Vermelho'),
('Rosa'),
('Bege'),
('Marrom');

INSERT INTO tamanhos (nome) VALUES
('P'),
('M'),
('G'),
('37'),
('38'),
('39'),
('40'),
('Único');

INSERT INTO produtos
(id_categoria, nome, id_cor, id_tamanho, descricao, preco, imagem_url, ativo) VALUES
(1, 'Camiseta Básica', 1, 1, 'Camiseta básica de algodão', 49.90, 'camiseta.jpg', TRUE),
(1, 'Camiseta Estampada', 2, 2, 'Camiseta com estampa moderna', 69.90, 'estampada.jpg', TRUE),
(2, 'Calça Jeans', 3, 5, 'Calça jeans tradicional', 129.90, 'calca_jeans.jpg', TRUE),
(2, 'Calça Jogger', 1, 2, 'Calça jogger confortável', 99.90, 'jogger.jpg', TRUE),
(3, 'Vestido Floral', 4, 1, 'Vestido estampado floral', 149.90, 'vestido.jpg', TRUE),
(3, 'Vestido Casual', 5, 2, 'Vestido para o dia a dia', 119.90, 'vestido_casual.jpg', TRUE),
(4, 'Tênis Casual', 2, 6, 'Tênis confortável para uso diário', 199.90, 'tenis.jpg', TRUE),
(4, 'Sandália Feminina', 6, 4, 'Sandália confortável', 89.90, 'sandalia.jpg', TRUE),
(5, 'Boné Esportivo', 1, 8, 'Boné ajustável', 39.90, 'bone.jpg', TRUE),
(5, 'Bolsa Feminina', 7, 8, 'Bolsa casual de mão', 159.90, 'bolsa.jpg', TRUE);

INSERT INTO formas_pagamento (nome, ativo) VALUES
('Pix', TRUE),
('Cartão de Crédito', TRUE),
('Cartão de Débito', TRUE),
('Boleto Bancário', TRUE);

INSERT INTO pedidos
(id_forma_pagamento, id_endereco, id_cliente, status, forma_pagamento, frete, total) VALUES
(1, 1, 1, 'Pendente', 'Pix', 15.00, 114.80),
(2, 2, 2, 'Processando', 'Cartão de Crédito', 20.00, 299.70),
(3, 3, 3, 'Enviado', 'Cartão de Débito', 12.00, 121.80),
(1, 4, 4, 'Entregue', 'Pix', 18.00, 217.90),
(4, 5, 5, 'Pendente', 'Boleto Bancário', 10.00, 319.80);

-- vincula cada endereço ao pedido feito com ele
UPDATE enderecos SET id_pedido = id_endereco;

INSERT INTO itens_pedido
(id_produto, id_pedido, quantidade, preco_unitario) VALUES
(1, 1, 2, 49.90),
(3, 2, 1, 129.90),
(5, 2, 1, 149.90),
(2, 3, 1, 69.90),
(9, 3, 1, 39.90),
(7, 4, 1, 199.90),
(5, 5, 1, 149.90),
(10, 5, 1, 159.90);

-- SELECT --

SELECT * FROM clientes;
SELECT * FROM enderecos;
SELECT * FROM categorias;
SELECT * FROM cores;
SELECT * FROM tamanhos;
SELECT * FROM produtos;
SELECT * FROM formas_pagamento;
SELECT * FROM pedidos;
SELECT * FROM itens_pedido;