CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    PRIMARY KEY(id)
);

CREATE TABLE tb_pizzas(
    id BIGINT AUTO_INCREMENT,
    nome_pizza VARCHAR(255) NOT NULL,
    valor DECIMAL(8, 2), -- DECIMAL é ideal para valores monetários
    ingredientes VARCHAR(255),
    borda_recheada BOOLEAN, -- Atributo extra
    categoria_id BIGINT,
    PRIMARY KEY(id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES 
('Salgada Tradicional', 'Pizzas clássicas e populares'),
('Salgada Especial', 'Ingredientes selecionados e gourmet'),
('Doce', 'Pizzas de sobremesa com chocolate ou frutas'),
('Vegetariana', 'Sem carne, focada em vegetais e queijos'),
('Vegana', 'Sem nenhum ingrediente de origem animal');

INSERT INTO tb_pizzas (nome_pizza, valor, ingredientes, borda_recheada, categoria_id) VALUES 
('Mussarela', 40.00, 'Queijo, tomate e orégano', true, 1),
('Calabresa', 38.00, 'Calabresa e cebola', false, 1),
('Margherita', 55.00, 'Molho, mussarela de búfala e manjericão', true, 2), -- Valor > 45, entre 50 e 100, tem 'M'
('Brigadeiro', 60.00, 'Chocolate e granulado', false, 3), -- Valor > 45, entre 50 e 100
('Romeu e Julieta', 65.00, 'Goiabada e queijo minas', true, 3), -- Valor > 45, entre 50 e 100, tem 'M' (Romeu)
('Camarão Premium', 120.00, 'Camarão, catupiry e alho poró', true, 2), -- Valor > 45, tem 'M'
('Cogumelos', 70.00, 'Shitake, shimeji e champignon', false, 5), -- Valor > 45, entre 50 e 100, tem 'M'
('Frango com Catupiry', 42.00, 'Frango desfiado e catupiry', true, 1);

-- SELECT para pizzas com valor maior do que R$ 45,00
SELECT * FROM tb_pizzas WHERE valor > 45.00;

-- SELECT para pizzas com valor entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;

-- SELECT para pizzas que possuam a letra M no atributo nome
-- O %M% busca a letra M em qualquer posição
SELECT * FROM tb_pizzas WHERE nome_pizza LIKE '%M%';

-- SELECT com INNER JOIN: Unindo tb_pizzas com tb_categorias
SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

-- SELECT com INNER JOIN: Apenas pizzas de uma categoria específica (Ex: Pizzas Doces)
SELECT tb_pizzas.nome_pizza, tb_pizzas.valor, tb_categorias.nome_categoria 
FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome_categoria = 'Doce';