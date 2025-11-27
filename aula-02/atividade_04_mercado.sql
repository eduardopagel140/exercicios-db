-- Aqui ao invés de fazer um DB de Açougue ou de um Hortifruti, resolvi juntar os dois em um só.
CREATE DATABASE db_mercado;

USE db_mercado;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    departamento VARCHAR(50) NOT NULL, -- Aqui defini se é Açougue ou Hortifruti
    descricao VARCHAR(255),
    PRIMARY KEY(id)
);

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
    nome_produto VARCHAR(255) NOT NULL,
    preco DECIMAL(8, 2),
    qt_produto INT,
    dt_validade DATE,
    categoria_id BIGINT,
    PRIMARY KEY(id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, departamento, descricao) VALUES 
('Bovinos', 'Açougue', 'Cortes de gado de primeira e segunda'),
('Aves', 'Açougue', 'Frangos, perus e patos'),
('Suínos', 'Açougue', 'Cortes de porco'),
('Frutas', 'Hortifruti', 'Frutas nacionais e importadas'),
('Verduras', 'Hortifruti', 'Folhas, temperos e vegetais frescos');

INSERT INTO tb_produtos (nome_produto, preco, qt_produto, dt_validade, categoria_id) VALUES 
('Picanha Angus', 130.00, 20, '2025-02-15', 1),
('Filé Mignon', 95.00, 15, '2025-02-12', 1),
('Coxa de Frango', 25.00, 50, '2025-01-30', 2),
('Costela de Porco', 45.00, 30, '2025-02-05', 3),
('Cereja Importada', 65.00, 10, '2025-01-28', 4),
('Maçã Fuji', 12.00, 100, '2025-02-10', 4),
('Couve Flor', 8.50, 40, '2025-01-25', 5),
('Kit Churrasco', 145.00, 5, '2025-02-20', 1);

-- SELECT para produtos com valor maior do que R$ 50,00
SELECT * FROM tb_produtos WHERE preco > 50.00;

-- SELECT para produtos com valor entre R$ 50,00 e R$ 150,00
SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

-- SELECT para produtos que possuam a letra C no atributo nome
SELECT * FROM tb_produtos WHERE nome_produto LIKE '%C%';

-- SELECT com INNER JOIN: Unindo tb_produtos com tb_categorias
-- Mostra o produto, categoria e a qual departamento (Açougue ou Hortifruti) pertence
SELECT tb_produtos.nome_produto, tb_categorias.nome_categoria, tb_categorias.departamento 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

-- SELECT filtrando por Departamento
-- Aqui tô trazendo todos os produtos que são do setor "Açougue", independente se é ave ou boi
SELECT tb_produtos.nome_produto, tb_produtos.preco, tb_categorias.nome_categoria 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.departamento = 'Açougue';