CREATE DATABASE db_rh_empresa;

USE db_rh_empresa;

CREATE TABLE tb_colaboradores(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(255) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE,
    PRIMARY KEY (id)
);

SELECT * FROM tb_colaboradores;

INSERT INTO tb_colaboradores (nome, cargo, salario, data_admissao) 
VALUES ("Maria Silva", "Desenvolvedora Senior", 5500.00, "2021-05-10");

INSERT INTO tb_colaboradores (nome, cargo, salario, data_admissao) 
VALUES ("João Santos", "Estagiário de RH", 1200.00, "2023-01-15");

INSERT INTO tb_colaboradores (nome, cargo, salario, data_admissao) 
VALUES ("Ana Pereira", "Analista de Marketing", 3200.00, "2022-08-20");

INSERT INTO tb_colaboradores (nome, cargo, salario, data_admissao) 
VALUES ("Felipe Bozo", "Estagiário Full Stack", 2200.00, "2023-03-01");

INSERT INTO tb_colaboradores (nome, cargo, salario, data_admissao) 
VALUES ("Eduardo Pagel", "Gerente de Projetos", 8900.00, "2020-11-05");

SELECT * FROM tb_colaboradores;

SELECT * FROM tb_colaboradores WHERE salario > 2500;

SELECT * FROM tb_colaboradores WHERE salario < 2300;

UPDATE tb_colaboradores 
SET salario = 2400.00, cargo = "Desenvolvedor Júnior" 
WHERE id = 2;

SELECT * FROM tb_colaboradores WHERE id = 2;