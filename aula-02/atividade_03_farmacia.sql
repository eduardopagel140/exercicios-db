CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    ativa BOOLEAN DEFAULT TRUE, -- Atributo extra para saber se a categoria ainda existe
    PRIMARY KEY(id)
);

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
    nome_produto VARCHAR(255) NOT NULL,
    valor DECIMAL(8, 2),
    data_validade DATE,
    laboratorio VARCHAR(255),
    categoria_id BIGINT,
    PRIMARY KEY(id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES 
('Medicamentos', 'Remédios controlados e genéricos'),
('Cosméticos', 'Produtos de beleza e cuidados com a pele'),
('Higiene Pessoal', 'Sabonetes, shampoos e pastas de dente'),
('Vitaminas', 'Suplementos vitamínicos e minerais'),
('Infantil', 'Fraldas, leites e produtos para bebês');

INSERT INTO tb_produtos (nome_produto, valor, data_validade, laboratorio, categoria_id) VALUES 
('Dipirona Sódica', 8.50, '2026-12-01', 'EMS', 1),
('Protetor Solar La Roche', 89.90, '2025-06-15', 'La Roche', 2),
('Creme Dental Colgate', 6.00, '2026-01-20', 'Colgate', 3), 
('Vitamina C Efervescente', 15.00, '2025-10-10', 'Bayer', 4),
('Fralda Pampers G', 65.00, '2027-02-01', 'P&G', 5),
('Xarope para Tosse', 25.00, '2024-12-30', 'Medley', 1),
('Cicatricure Gel', 55.00, '2025-08-01', 'Genomma', 2),
('Sabonete Líquido', 12.00, '2026-05-15', 'Dove', 3);

-- SELECT para produtos com valor maior do que R$ 50,00
SELECT * FROM tb_produtos WHERE valor > 50.00;

-- SELECT para produtos com valor entre R$ 5,00 e R$ 60,00
SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

-- SELECT para produtos que possuam a letra C no atributo nome
-- O %C% busca a letra C em qualquer posição
SELECT * FROM tb_produtos WHERE nome_produto LIKE '%C%';

-- SELECT com INNER JOIN: Unindo tb_produtos com tb_categorias
SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

-- SELECT com INNER JOIN: Apenas produtos de uma categoria específica (Ex: Cosméticos)
SELECT tb_produtos.nome_produto, tb_produtos.valor, tb_categorias.nome_categoria 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome_categoria = 'Cosméticos';