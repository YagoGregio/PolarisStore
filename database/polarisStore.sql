CREATE DATABASE polarisStore;
USE polarisStore;

CREATE TABLE clientes(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enderecos(
    id_endereco INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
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
    nome VARCHAR(100) NOT NULL  
);

CREATE TABLE produtos(
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL,
    imagem_url VARCHAR(255),
    ativo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE variacoes(
    id_variacao INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    cor VARCHAR(30) NOT NULL,
    estoque INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

CREATE TABLE formas_pagamento(
    id_forma_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE pedidos(
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_endereco INT NOT NULL,
    id_forma_pagamento INT NOT NULL,
    status ENUM('Pendente', 'Processando', 'Enviado', 'Entregue', 'Cancelado') DEFAULT 'Pendente',
    frete DECIMAL(10, 2) NOT NULL DEFAULT 0,
    total DECIMAL(10, 2) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_endereco) REFERENCES enderecos(id_endereco),
    FOREIGN KEY (id_forma_pagamento) REFERENCES formas_pagamento(id_forma_pagamento)
);

CREATE TABLE itens_pedido(
    id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_variacao INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_variacao) REFERENCES variacoes(id_variacao)
);

USE polarisStore;

-- INSERT CLIENTES
INSERT INTO clientes (nome, email, senha, telefone) VALUES
('Ana Silva', 'ana@gmail.com', '123456', '(11) 99999-1111'),
('João Santos', 'joao@gmail.com', '123456', '(11) 98888-2222'),
('Maria Oliveira', 'maria@gmail.com', '123456', '(21) 97777-3333'),
('Pedro Costa', 'pedro@gmail.com', '123456', '(31) 96666-4444'),
('Lucas Ferreira', 'lucas@gmail.com', '123456', '(41) 95555-5555');

-- INSERT ENDERECOS
INSERT INTO enderecos
(id_cliente, cep, rua, numero, complemento, bairro, cidade, estado) VALUES
(1, '01001-000', 'Rua das Flores', '100', 'Apto 12', 'Centro', 'São Paulo', 'SP'),
(2, '20040-002', 'Rua do Ouvidor', '250', NULL, 'Centro', 'Rio de Janeiro', 'RJ'),
(3, '30130-110', 'Rua da Bahia', '350', 'Casa', 'Centro', 'Belo Horizonte', 'MG'),
(4, '80010-000', 'Rua XV de Novembro', '500', NULL, 'Centro', 'Curitiba', 'PR'),
(5, '40020-000', 'Avenida Sete', '700', 'Apto 5', 'Centro', 'Salvador', 'BA');

-- INSERT CATEGORIAS
INSERT INTO categorias (nome) VALUES
('Camisetas'),
('Calças'),
('Vestidos'),
('Calçados'),
('Acessórios');

-- INSERT PRODUTOS
INSERT INTO produtos
(id_categoria, nome, descricao, preco, imagem_url, ativo) VALUES
(1, 'Camiseta Básica', 'Camiseta básica de algodão', 49.90, 'camiseta.jpg', TRUE),
(1, 'Camiseta Estampada', 'Camiseta com estampa moderna', 69.90, 'estampada.jpg', TRUE),
(2, 'Calça Jeans', 'Calça jeans tradicional', 129.90, 'calca_jeans.jpg', TRUE),
(2, 'Calça Jogger', 'Calça jogger confortável', 99.90, 'jogger.jpg', TRUE),
(3, 'Vestido Floral', 'Vestido estampado floral', 149.90, 'vestido.jpg', TRUE),
(3, 'Vestido Casual', 'Vestido para o dia a dia', 119.90, 'vestido_casual.jpg', TRUE),
(4, 'Tênis Casual', 'Tênis confortável para uso diário', 199.90, 'tenis.jpg', TRUE),
(4, 'Sandália Feminina', 'Sandália confortável', 89.90, 'sandalia.jpg', TRUE),
(5, 'Boné Esportivo', 'Boné ajustável', 39.90, 'bone.jpg', TRUE),
(5, 'Bolsa Feminina', 'Bolsa casual de mão', 159.90, 'bolsa.jpg', TRUE);

-- INSERT VARIACOES
INSERT INTO variacoes
(id_produto, tamanho, cor, estoque) VALUES
(1, 'P', 'Preto', 20),
(1, 'M', 'Branco', 15),
(1, 'G', 'Azul', 10),
(2, 'M', 'Preto', 12),
(2, 'G', 'Branco', 8),
(3, '38', 'Azul', 10),
(3, '40', 'Azul', 15),
(4, 'M', 'Preto', 12),
(5, 'P', 'Vermelho', 7),
(5, 'M', 'Rosa', 9),
(6, 'M', 'Preto', 10),
(7, '39', 'Branco', 8),
(7, '40', 'Preto', 12),
(8, '37', 'Bege', 10),
(9, 'Único', 'Preto', 20),
(10, 'Único', 'Marrom', 5);

-- INSERT FORMAS DE PAGAMENTO
INSERT INTO formas_pagamento (nome, ativo) VALUES
('Pix', TRUE),
('Cartão de Crédito', TRUE),
('Cartão de Débito', TRUE),
('Boleto Bancário', TRUE);

-- INSERT PEDIDOS
INSERT INTO pedidos
(id_cliente, id_endereco, id_forma_pagamento, status, frete, total) VALUES
(1, 1, 1, 'Pendente', 15.00, 114.80),
(2, 2, 2, 'Processando', 20.00, 169.90),
(3, 3, 3, 'Enviado', 12.00, 141.90),
(4, 4, 1, 'Entregue', 18.00, 217.90),
(5, 5, 4, 'Pendente', 10.00, 209.80);

-- INSERT ITENS_PEDIDO
INSERT INTO itens_pedido
(id_pedido, id_variacao, quantidade, preco_unitario) VALUES
(1, 1, 2, 49.90),
(2, 6, 1, 129.90),
(2, 9, 1, 149.90),
(3, 4, 1, 69.90),
(3, 15, 1, 39.90),
(4, 12, 1, 199.90),
(5, 10, 1, 149.90),
(5, 16, 1, 159.90);

SELECT * FROM clientes;

SELECT * FROM enderecos;

SELECT * FROM categorias;

SELECT * FROM produtos;

SELECT * FROM variacoes;

SELECT * FROM formas_pagamento;

SELECT * FROM pedidos;

SELECT * FROM itens_pedido;