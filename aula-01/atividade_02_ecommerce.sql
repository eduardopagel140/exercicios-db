CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2) NOT NULL, -- DECIMAL para valores monetários
    quantidade INT,
    marca VARCHAR(255),
    PRIMARY KEY (id)
);

SELECT * FROM tb_produtos;

-- Produtos com valor > 500
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Smartphone Galaxy", 1500.00, 50, "Samsung");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Notebook Inspiron", 3500.00, 20, "Dell");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Console PlayStation 5", 4500.00, 10, "Sony");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Smart TV 50", 2200.00, 15, "LG");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Cadeira Gamer", 850.00, 30, "DXRacer");

-- Produtos com valor < 500
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Mouse Sem Fio", 45.90, 100, "Logitech");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Teclado Mecânico", 250.00, 40, "Redragon");
INSERT INTO tb_produtos (nome, preco, quantidade, marca) VALUES ("Fones de Ouvido", 120.00, 60, "JBL");

SELECT * FROM tb_produtos WHERE preco > 500;

SELECT * FROM tb_produtos WHERE preco < 500;

UPDATE tb_produtos 
SET preco = 59.90, quantidade = 95
WHERE id = 6;

SELECT * FROM tb_produtos WHERE id = 6;