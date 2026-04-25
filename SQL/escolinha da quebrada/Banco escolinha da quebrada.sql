CREATE DATABASE escola;
USE escola;

CREATE TABLE curso(
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50),
  	cargaH DECIMAL(5,2) /*Alterado*/
);

CREATE TABLE professor(
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(200),
    formacao VARCHAR(50),
    cargaH DECIMAL(5,2), /*Alterado*/
    h_aula DECIMAL(3,2)
);

CREATE TABLE aluno(
	ra INT PRIMARY KEY,
    nome VARCHAR(200),
    idade INT,
  	cursoID INT,
  	telefone VARCHAR(13),
  	endereco VARCHAR(255),
  	cpf VARCHAR(11),
  
  	FOREIGN KEY (cursoID) REFERENCES curso(id)
);

CREATE TABLE modulo(
	id INT PRIMARY KEY AUTO_INCREMENT,
  	nome VARCHAR(50),
  	cargaH DECIMAL(5,2), /*Alterado*/
  	cursoID INT,
  	professorID INT,
  
  	FOREIGN KEY (cursoID) REFERENCES curso(id),
  	FOREIGN KEY (professorID) REFERENCES professor(id)
);

CREATE TABLE nota(
	id INT PRIMARY KEY AUTO_INCREMENT,
  	moduloID INT,
  	professorID INT,
  	alunoID INT,
  	valor DECIMAL(4,2), /*Alterado*/
  	data_avaliacao DATE,
  
  	FOREIGN KEY (moduloID) REFERENCES modulo(id),
  	FOREIGN KEY (professorID) REFERENCES professor(id),
  	FOREIGN KEY (alunoID) REFERENCES aluno(ra)
);

-- =============================================================== INSERT INTO

-- INSERTS NA TABELA curso=================================
INSERT INTO curso (nome, cargaH) VALUES 
('Informática Básica', 40.00),
('aula de sapato', 10.00),
('aula de aura do picollo', 2.00),
('auradynamics', 33.00),
('como hacker bicicletas', 69.00),
('estudo de mapas com zoro', 22.00),
('kogama', 68.00),
('matematica', 50.00);

SELECT * FROM curso;

-- INSERTS NA TABELA professor==========================

INSERT INTO professor (nome, formacao, cargaH, h_aula) VALUES
('deberson', 'dobrador de ar', 1.00, 5.00),
('cavalo', 'andar em duas pernas', 6.00, 5.00),
('lesma', 'pilotagem de f1', 5.00, 3.00),
('palhaço', 'palhaçagem', 5.00, 9.00),
('renan', 'é o renan nao tem como', 8.00, 7.00),
('jao', 'taxiamento de elefantes', 9.00, 2.00),
('MOUSEzes', 'guia de cursores', 1.00, 3.01),
('gigachad', 'levantamento de planeta', 10.00, 4.00);

select * from professor;


-- INSERTS NA TABELA aluno==============================
insert into aluno (ra, nome, idade, cursoID, telefone, endereco, cpf) values
(1, 'paulo dubstep', 12, 1, '11098765432', 'esquina ali do lado', '12345678910'),
(2, 'barbie', 50, 2, '1120934632538', 'barzinho do jao', '1236547890'),
(3, 'johnny depp', 13, 3, '112345678890', 'debaixo da ponte', '0987654321'),
(4, 'hominho', 99, 4, '11234567890', 'um helicoptero', '12345678901'),
(5, 'thundere', 1, 5, '11234567890', 'maionese', '12345678901'),
(6, 'cachorro', 78, 6, '11098765432', 'churras', '12345678910'),
(7, 'deimos', 45, 7, '11098765432', 'olimpo', '12345678910'),
(8, 'kratos', 23, 8, '11098765432', 'ceu', '12345678910');

select * from aluno;

-- INSERTS NA TABELA modulo=============================
insert into modulo (nome, cargaH, cursoID, professorID) VALUES
('logica reversa', 10.00, 1, 9),
('programação em redstone', 12.00, 2, 10),
('como enxergar mais forte', 15.00, 3, 11),
('ativação de cheats an SA', 20.00, 4, 12),
('piloto de helicoptero', 18.00, 5, 13),
('redes', 14.00, 6, 14),
('domar animais', 25.00, 7, 15),
('beatbox gago', 30.00, 8, 16);



-- INSERTS NA TABELA nota===============================
INSERT INTO nota (moduloID, professorID, alunoID, valor, data_avaliacao) VALUES
(9,9,1,7.01,'2026-03-01'),
(10,10,2,7.50,'2026-03-02'),
(11,11,3,9.00,'2026-03-03'),
(12,12,4,6.75,'2026-03-04'),
(13,13,5,8.00,'2026-03-05'),
(14,14,6,7.25,'2026-03-06'),
(15,15,7,9.50,'2026-03-07'),
(16,16,8,10.00,'2026-03-08');

-- ======================================================= update
-- atualizar o nome de um curso

update curso
set nome = 'informatica acavaadawd'
where id = 1;

select * from curso;

-- ===========================================================
-- Deletar um curso especifico
-- delete from curso
-- where ra = 1;

select * from curso;
SELECT * FROM professor;
select * from aluno;
select * from modulo;
select * from nota;

-- ================= atualizar dados existentes ===============

-- cursos atualizados
UPDATE curso SET nome = "Tryhard de informatica" where id = 1;
UPDATE curso SET nome = "sapateamento" where id = 2;

-- formaçao de um professor
UPDATE professor SET formacao = "voar" where id = 9;
-- carga horaria de outro professor
UPDATE professor SET cargaH = "9.99" where id = 10;

-- endereço de um aluno
UPDATE aluno set endereco = "aqui mesmo" where ra = 1;
-- telefone de outro aluno
UPDATE aluno set telefone = "9999999999" where ra = 2;

-- nome de um modulo
UPDATE modulo set nome = "asreveR acigóL" where id = 9;
-- carga horaria em outro
UPDATE modulo set cargaH = "99.99" where id = 10;

-- nota de dois alunos diferentes
UPDATE nota set valor = "99.99" where id = 17;
UPDATE nota set valor = "00.01" where id = 18;

-- ======================================= DELETAR UM ALUNO DO REGISTRO

-- aluno obliterado com sucesso
DELETE FROM nota where alunoID = 8;
DELETE FROM aluno where ra = 8;