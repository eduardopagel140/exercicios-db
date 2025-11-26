CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_estudantes(
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT,
    turma VARCHAR(255),
    nota DECIMAL(4,2) NOT NULL, -- DECIMAL(4,2) permite notas como 10.00
    PRIMARY KEY (id)
);

SELECT * FROM tb_estudantes;

-- Estudantes com nota > 7.0
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Rafael Silva", 15, "1º Ano A", 8.5);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Julia Machado", 16, "2º Ano B", 9.0);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Pedro Santos", 15, "1º Ano A", 7.5);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Amanda Costa", 17, "3º Ano C", 10.0);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Bruno Lima", 16, "2º Ano B", 8.0);

-- Estudantes com nota < 7.0
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Felipe Souza", 15, "1º Ano A", 5.5);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Carolina Dias", 17, "3º Ano C", 6.8);
INSERT INTO tb_estudantes (nome, idade, turma, nota) VALUES ("Lucas Pereira", 16, "2º Ano B", 4.0);

SELECT * FROM tb_estudantes;

SELECT * FROM tb_estudantes WHERE nota > 7.0;

SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes 
SET nota = 6.0 
WHERE id = 8;

SELECT * FROM tb_estudantes WHERE id = 8;

SELECT * FROM tb_estudantes;