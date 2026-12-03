create database tomatix;

use tomatix;

CREATE TABLE EMPRESA(
id INT PRIMARY KEY AUTO_INCREMENT,
razaoSocial VARCHAR(100) NOT NULL,
cnpj CHAR(14) NOT NULL,
dtCadastro DATETIME DEFAULT current_timestamp NOT NULL,
token CHAR(5) NOT NULL,
tipo VARCHAR(45) NOT NULL,
CONSTRAINT ch_tipo_empresa CHECK (tipo IN ('filial','matriz'))
);

CREATE TABLE ENDERECO(
id INT PRIMARY KEY AUTO_INCREMENT,
logradouro VARCHAR(45) NOT NULL,
numero INT NOT NULL,
cep CHAR(8) NOT NULL,
uf CHAR(2) NOT NULL,
cidade VARCHAR(45),
bairro VARCHAR(45),
fk_empresa INT NOT NULL,
FOREIGN KEY (fk_empresa) REFERENCES EMPRESA (id)
);

CREATE TABLE USUARIO(
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL,
senha VARCHAR(45) NOT NULL,
dtCadastro DATETIME DEFAULT current_timestamp NOT NULL,
fk_empresa INT NOT NULL,
FOREIGN KEY (fk_empresa) REFERENCES EMPRESA (id)
);

CREATE TABLE ESTUFA(
id INT PRIMARY KEY AUTO_INCREMENT,
tipoFase VARCHAR(45) NOT NULL,
CONSTRAINT ch_fase_estufa CHECK (tipoFase IN ('mudas','vegetativa','reprodutiva')),
identificador CHAR(45) NOT NULL,
fk_empresa INT NOT NULL,
FOREIGN KEY (fk_empresa) REFERENCES EMPRESA (id)
);

CREATE TABLE SENSOR(
id INT PRIMARY KEY AUTO_INCREMENT,
dtInstalacao DATETIME DEFAULT current_timestamp NOT NULL,
numeroSerie CHAR(6) NOT NULL,
statusSensor VARCHAR(45) NOT NULL,
CONSTRAINT ch_status_sensor CHECK (statusSensor IN ('ativo','inativo','manutencao')),
fk_estufa INT NOT NULL,
FOREIGN KEY (fk_estufa) REFERENCES ESTUFA (id)
);

CREATE TABLE LEITURA_LUMINOSIDADE(
id INT PRIMARY KEY AUTO_INCREMENT,
dtHora DATETIME DEFAULT current_timestamp NOT NULL,
ppfd DECIMAL(10,2) NOT NULL,
fk_sensor INT NOT NULL,
FOREIGN KEY (fk_sensor) REFERENCES SENSOR (id)
);

CREATE TABLE REGISTRO(
id INT PRIMARY KEY AUTO_INCREMENT,
registro VARCHAR(45) NOT NULL,
CONSTRAINT ch_registro_tipo CHECK (registro IN ('cuidado','critico')),
fk_leitura INT NOT NULL,
FOREIGN KEY (fk_leitura) REFERENCES LEITURA_LUMINOSIDADE (id)
);

CREATE TABLE MENSAGEM_CADASTRO(
id INT PRIMARY KEY AUTO_INCREMENT,
dtEnvio DATETIME DEFAULT current_timestamp NOT NULL,
nome VARCHAR(75) NOT NULL,
email VARCHAR(75) NOT NULL,
telefone CHAR(11) NOT NULL,
descricao VARCHAR(450) NOT NULL
);

-- 1. Inserir Empresa
INSERT INTO EMPRESA (razaoSocial, cnpj, token, tipo) VALUES
('AgroIndustria produção agricola e hortifruti LTDA', '00123456000199', 'PJX59', 'matriz');

-- 2. Inserir Endereço
INSERT INTO ENDERECO (logradouro, numero, cep, uf, cidade, bairro, fk_empresa) VALUES
('Av. Paulista', 1000, '01310100', 'SP', 'São Paulo', 'Bela Vista', 1);

-- 3. Inserir Usuários
INSERT INTO USUARIO (nome, email, senha, fk_empresa) VALUES
('FERNANDO BRANDÃO', 'brandao.fernando@gmail.com', '12345678', 1),
('JULIA ARARIPE', 'julia.araripe@gmail.com', '12345678', 1),
('MARCOS ANTONIO', 'marcos.antonio@gmail.com', '12345678', 1);

-- 4. Inserir Estufas
INSERT INTO ESTUFA (tipoFase, identificador, fk_empresa) VALUES
('mudas', 'mudas01', 1),
('vegetativa', 'vegetativa01', 1),
('reprodutiva', 'reprodutiva01', 1);

-- 5. Inserir Sensores
INSERT INTO SENSOR (numeroSerie, statusSensor, fk_estufa) VALUES
('021526', 'ativo', 1),
('158620', 'ativo', 2),
('547100', 'ativo', 3);

-- Inserindo dados na tabela registro
INSERT INTO REGISTRO (registro, fk_leitura) VALUES 
-- SEGUNDA-FEIRA
('cuidado', 1), 
('cuidado', 2), 
('critico', 3), 
('critico', 4),

-- TERÇA-FEIRA
('cuidado', 5), 
('cuidado', 6), 
('cuidado', 7), 
('cuidado', 8), 
('critico', 9),

-- QUARTA-FEIRA 
('cuidado', 10), 
('critico', 11),

-- QUINTA-FEIRA 
('cuidado', 12), 
('cuidado', 13), 
('critico', 14),

-- SEXTA-FEIRA 
('cuidado', 15), 
('critico', 16), 
('critico', 17),

-- SÁBADO 
('cuidado', 18), 
('cuidado', 19), 
('critico', 20),

-- DOMINGO 
('cuidado', 21), 
('critico', 22); 


-- CREATE VIEW USUARIO, EMPRESA E ENDERECO
create view v_usuario_empresa_endereco as
select U.id as 'ID',
U.nome as 'NOME',
U.email as 'EMAIL',
U.senha as 'SENHA',
E.razaoSocial 'RAZÃO SOCIAL',
E.cnpj as 'CNPJ',
E.tipo as 'TIPO DE EMPRESA',
EN.logradouro as 'LOGRADOURO',
EN.numero as 'NUMERO',
EN.bairro as 'BAIRRO',
EN.uf as 'UNIDADE FEDERRATIVA',
EN.CIDADE as 'CIDADE',
EN.cep as 'CEP'
FROM USUARIO AS U
 JOIN EMPRESA AS E
ON U.fk_empresa = E.id
JOIN ENDERECO AS EN 
ON EN.fk_empresa = E.id;

-- SELECT VIEW
SELECT * FROM v_usuario_empresa_endereco;

-- SELECT LEITURA LUMINOSIDADE E REGISTRO
SELECT 
L.ppfd as 'PPFD',
R.registro as 'REGISTRO DE ALERTAS'
FROM LEITURA_LUMINOSIDADE AS L
JOIN REGISTRO AS R
ON R.fk_leitura = L.id;

-- CREATE VIEW LEITURA_LUMINOSIDADE, REGISTRO E ESTUFA
CREATE VIEW v_leitura_registro_estufa
SELECT 
L.ppfd as 'PPFD',
R.registro as 'REGISTRO DE ALERTAS',
E.tipoFase as 'FASE DO TOMATE',
E.identificador as 'IDENTIFICAÇÃO DA ESTUFA'
FROM LEITURA_LUMINOSIDADE AS L
JOIN REGISTRO AS R
ON R.fk_leitura = L.id
 JOIN ESTUFA AS E
 ON R.fk_estufa = E.id;

 -- SELECT VIEW
 SELECT * FROM v_leitura_registro_estufa;
 
 -- SELECT ESTUFA COM SENSOR
 SELECT 
 E.tipoFase as 'FASE DO TOMATE',
 E.identificador as 'IDENTIFICADOR DA ESTUFA',
 S.dtInstalacao as 'DATA DE INSTALAÇÃO',
 S.numeroSerie as 'NUMERO DE SERIE',
 S.statusSensor as 'STATUS DO SENSOR'
 FROM ESTUFA AS E
 JOIN SENSOR AS S
 ON S.fk_estufa = E.id;
 