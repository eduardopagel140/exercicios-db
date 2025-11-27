CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT,
    nome_classe VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    habilidade_especial VARCHAR(255),
    PRIMARY KEY(id)
);

CREATE TABLE tb_personagens(
    id BIGINT AUTO_INCREMENT,
    nome_personagem VARCHAR(255) NOT NULL,
    poder_ataque INT,
    poder_defesa INT,
    nivel INT,
    classe_id BIGINT,
    PRIMARY KEY(id),
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome_classe, descricao, habilidade_especial) VALUES 
('Guerreiro', 'Especialista em combate corpo a corpo', 'Fúria de Batalha'),
('Mago', 'Especialista em feitiços e dano mágico', 'Bola de Fogo'),
('Arqueiro', 'Especialista em ataques à distância', 'Chuva de Flechas'),
('Paladino', 'Guerreiro sagrado com alta defesa', 'Escudo Divino'),
('Ladino', 'Especialista em furtividade e velocidade', 'Ataque das Sombras');

SELECT * FROM tb_classes;

INSERT INTO tb_personagens (nome_personagem, poder_ataque, poder_defesa, nivel, classe_id) VALUES 
('Thorin', 2500, 1800, 50, 1),
('Gandalf', 3000, 1200, 60, 2),
('Legolas', 2200, 1500, 55, 3),
('Uther', 1800, 2500, 58, 4),
('Conan', 2600, 1100, 45, 1),
('Cecilia', 1500, 900, 30, 3),
('Garrett', 1900, 800, 40, 5),
('Merlin', 2800, 1300, 65, 2);

-- SELECT para Personagens com poder de ataque maior do que 2000
SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

-- SELECT para Personagens com poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

-- SELECT para Personagens que possuem a letra C no atributo nome
-- O % antes e depois indica que o C pode estar em qualquer lugar (início, meio ou fim)
SELECT * FROM tb_personagens WHERE nome_personagem LIKE '%C%';

-- SELECT com INNER JOIN: Unindo tb_personagens com tb_classes
SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

-- SELECT com INNER JOIN: Apenas personagens de uma classe específica (Arqueiros)
SELECT tb_personagens.nome_personagem, tb_classes.nome_classe 
FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome_classe = 'Arqueiro';