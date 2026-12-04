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
descricao VARCHAR(450) NOT NULL
);
ALTER TABLE REGISTRO AUTO_INCREMENT = 1;
ALTER TABLE LEITURA_LUMINOSIDADE AUTO_INCREMENT = 1;
-- //////////////////// INSERTS //////////////////////////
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

-- Inserir Leituras
-- ESTUFA 1 (sensor 1): +35 leituras complementares (tarde/noite nos 6 dias)
INSERT INTO LEITURA_LUMINOSIDADE (dtHora, ppfd, fk_sensor) VALUES
-- 6 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '12:00:00'), 310.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '13:00:00'), 340.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '14:00:00'), 325.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '15:00:00'), 280.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '16:00:00'), 190.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '17:00:00'), 110.00, 1),
-- 5 dias atrás (já tinha 12:00:00, continua às 13:00:00)
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '13:00:00'), 350.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '14:00:00'), 330.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '15:00:00'), 290.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '16:00:00'), 210.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '17:00:00'), 140.00, 1),
-- 4 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '10:00:00'), 260.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '11:00:00'), 295.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '12:00:00'), 315.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '13:00:00'), 180.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '14:00:00'), 150.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '15:00:00'), 240.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '16:00:00'), 175.00, 1),
-- 3 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '11:00:00'), 270.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '12:00:00'), 335.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '13:00:00'), 360.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '14:00:00'), 310.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '15:00:00'), 250.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '16:00:00'), 160.00, 1),
-- 2 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '11:00:00'), 210.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '12:00:00'), 285.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '13:00:00'), 300.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '14:00:00'), 275.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '15:00:00'), 195.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '16:00:00'), 130.00, 1),
-- ontem
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '11:00:00'), 265.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '12:00:00'), 345.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '13:00:00'), 355.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '14:00:00'), 320.00, 1),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '15:00:00'), 230.00, 1);

-- ESTUFA 2 (sensor 2): +36 leituras complementares (perfil mais iluminado)
INSERT INTO LEITURA_LUMINOSIDADE (dtHora, ppfd, fk_sensor) VALUES
-- 6 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '09:00:00'), 320.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '10:00:00'), 360.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '11:00:00'), 410.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '12:00:00'), 450.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '13:00:00'), 430.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '14:00:00'), 390.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '15:00:00'), 310.00, 2),
-- 5 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '10:00:00'), 290.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '11:00:00'), 370.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '12:00:00'), 420.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '13:00:00'), 440.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '14:00:00'), 380.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '15:00:00'), 260.00, 2),
-- 4 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '09:00:00'), 330.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '10:00:00'), 385.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '11:00:00'), 415.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '12:00:00'), 460.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '13:00:00'), 425.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '14:00:00'), 340.00, 2),
-- 3 dias atrás (dia nublado/baixa luz mantendo seu padrão)
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '10:00:00'),  95.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '11:00:00'), 120.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '12:00:00'), 150.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '13:00:00'), 135.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '14:00:00'), 110.00, 2),
-- 2 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '09:00:00'), 310.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '10:00:00'), 355.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '11:00:00'), 400.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '12:00:00'), 435.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '13:00:00'), 410.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '14:00:00'), 330.00, 2),
-- ontem
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '09:00:00'), 340.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '10:00:00'), 390.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '11:00:00'), 430.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '12:00:00'), 470.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '13:00:00'), 445.00, 2),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '14:00:00'), 360.00, 2);

-- ESTUFA 3 (sensor 3): +36 leituras complementares (perfil mais sombreado)
INSERT INTO LEITURA_LUMINOSIDADE (dtHora, ppfd, fk_sensor) VALUES
-- 6 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '10:00:00'), 195.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '11:00:00'), 220.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '12:00:00'), 245.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '13:00:00'), 230.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '14:00:00'), 200.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 6 DAY, '15:00:00'), 165.00, 3),
-- 5 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '09:00:00'), 185.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '10:00:00'), 210.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '11:00:00'), 235.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '12:00:00'), 260.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '13:00:00'), 240.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '14:00:00'), 190.00, 3),
-- 4 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '09:00:00'),  85.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '10:00:00'), 110.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '11:00:00'), 140.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '12:00:00'), 165.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '13:00:00'), 150.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 4 DAY, '14:00:00'), 120.00, 3),
-- 3 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '09:00:00'), 195.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '10:00:00'), 225.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '11:00:00'), 250.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '12:00:00'), 270.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '13:00:00'), 245.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '14:00:00'), 195.00, 3),
-- 2 dias atrás
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '10:00:00'),  95.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '11:00:00'), 115.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '12:00:00'), 135.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '13:00:00'), 125.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '14:00:00'), 100.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 2 DAY, '15:00:00'),  80.00, 3),
-- ontem
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '09:00:00'), 175.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '10:00:00'), 205.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '11:00:00'), 230.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '12:00:00'), 255.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '13:00:00'), 235.00, 3),
(TIMESTAMP(CURDATE() - INTERVAL 1 DAY, '14:00:00'), 185.00, 3);
-- 6. Inserir registros
INSERT INTO REGISTRO (registro, fk_leitura)
SELECT
    CASE WHEN L.ppfd < 150 THEN 'critico' ELSE 'cuidado' END,
    L.id
FROM LEITURA_LUMINOSIDADE L
WHERE NOT EXISTS (SELECT 1 FROM REGISTRO R WHERE R.fk_leitura = L.id);

-- ///////////////// SELECTS ///////////////////////

-- SELECT USUARIO, EMPRESA E ENDERECO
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

-- SELECT LEITURA LUMINOSIDADE E REGISTRO
SELECT 
L.ppfd as 'PPFD',
R.registro as 'REGISTRO DE ALERTAS'
FROM LEITURA_LUMINOSIDADE AS L
JOIN REGISTRO AS R
ON R.fk_leitura = L.id;

-- SELECT LEITURA_LUMINOSIDADE, REGISTRO E ESTUFA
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
 use tomatix_local;
 
 select * from usuario;
 SELECT 
		id,
		tipoFase,
		identificador,
		fk_empresa
	FROM ESTUFA
	WHERE fk_empresa = 1;
use tomatix_local;
 select * from usuario;
 SELECT id, nome, email, fk_empresa as empresaId FROM USUARIO WHERE email = 'm@gmail.com' AND senha = '123';

-- ============================================================
-- VIEWS ADICIONADAS PARA A APRESENTAÇÃO (EXPLICAÇÕES EM PORTUGUÊS)
-- Estas views usam apenas SQL básico (SELECT, JOIN, COUNT, DATE_FORMAT, DATE)
-- e servem para facilitar a demonstração das queries durante a banca.
-- Elas são opcionais: o app não depende delas, mas ajudam a mostrar dados
-- rapidamente no MySQL.
-- ============================================================

-- vw_estufas: lista estufas com o nome da empresa
-- Uso: SELECT * FROM vw_estufas WHERE fk_empresa = 1;
CREATE OR REPLACE VIEW vw_estufas AS
SELECT
    e.id,
    e.identificador,
    e.tipoFase,
    e.fk_empresa,
    emp.razaoSocial AS empresa
FROM ESTUFA e
    INNER JOIN EMPRESA emp ON e.fk_empresa = emp.id;

-- vw_leituras_por_estufa: todas as leituras com referência à estufa e ao sensor
-- Uso: SELECT * FROM vw_leituras_por_estufa WHERE fk_estufa = 1 ORDER BY dtHora DESC LIMIT 24;
CREATE OR REPLACE VIEW vw_leituras_por_estufa AS
SELECT
    l.id,
    l.dtHora,
    l.ppfd,
    l.fk_sensor AS sensor_id,
    s.fk_estufa
FROM LEITURA_LUMINOSIDADE l
    INNER JOIN SENSOR s ON l.fk_sensor = s.id;

-- vw_leituras_tempo_real: leitura mais recente por estufa
-- Uso: SELECT * FROM vw_leituras_tempo_real WHERE fk_estufa = 1;
CREATE OR REPLACE VIEW vw_leituras_tempo_real AS
SELECT
    l.id,
    l.ppfd,
    l.dtHora,
    s.fk_estufa
FROM LEITURA_LUMINOSIDADE l
    INNER JOIN SENSOR s ON l.fk_sensor = s.id
    INNER JOIN (
        SELECT s2.fk_estufa AS estufa, MAX(l2.id) AS maxid
        FROM LEITURA_LUMINOSIDADE l2
            INNER JOIN SENSOR s2 ON l2.fk_sensor = s2.id
        GROUP BY s2.fk_estufa
    ) mx ON mx.maxid = l.id AND mx.estufa = s.fk_estufa;

-- vw_leituras_por_hora: média por hora (base para gráfico de 24h)
-- Uso: SELECT * FROM vw_leituras_por_hora WHERE fk_estufa = 1 AND dia = (SELECT MAX(dia) FROM vw_leituras_por_hora WHERE fk_estufa = 1) ORDER BY hora;
CREATE OR REPLACE VIEW vw_leituras_por_hora AS
SELECT
    s.fk_estufa,
    DATE(l.dtHora) AS dia,
    DATE_FORMAT(l.dtHora, '%H:00') AS hora,
    AVG(l.ppfd) AS ppfd_medio,
    MAX(l.id) AS ultima_leitura
FROM LEITURA_LUMINOSIDADE l
    INNER JOIN SENSOR s ON l.fk_sensor = s.id
GROUP BY s.fk_estufa, DATE(l.dtHora), DATE_FORMAT(l.dtHora, '%H:00');

-- vw_alertas_por_dia: quantidade de alertas por dia, por estufa
-- Uso: SELECT * FROM vw_alertas_por_dia WHERE fk_estufa = 1 ORDER BY dia;
CREATE OR REPLACE VIEW vw_alertas_por_dia AS
SELECT
    s.fk_estufa,
    DATE(l.dtHora) AS dia,
    DATE_FORMAT(l.dtHora, '%d/%m') AS dia_formatado,
    COUNT(CASE WHEN r.registro = 'cuidado' THEN 1 END) AS cuidado,
    COUNT(CASE WHEN r.registro = 'critico' THEN 1 END) AS critico
FROM REGISTRO r
    INNER JOIN LEITURA_LUMINOSIDADE l ON r.fk_leitura = l.id
    INNER JOIN SENSOR s ON l.fk_sensor = s.id
GROUP BY s.fk_estufa, DATE(l.dtHora), DATE_FORMAT(l.dtHora, '%d/%m');

-- vw_kpis_alertas: KPIs gerais por estufa (total, cuidado, critico)
-- Uso: SELECT * FROM vw_kpis_alertas WHERE fk_estufa = 1;
CREATE OR REPLACE VIEW vw_kpis_alertas AS
SELECT
    s.fk_estufa,
    COUNT(r.id) AS total,
    COUNT(CASE WHEN r.registro = 'cuidado' THEN 1 END) AS cuidado,
    COUNT(CASE WHEN r.registro = 'critico' THEN 1 END) AS critico
FROM REGISTRO r
    INNER JOIN LEITURA_LUMINOSIDADE l ON r.fk_leitura = l.id
    INNER JOIN SENSOR s ON l.fk_sensor = s.id
GROUP BY s.fk_estufa;

-- Exemplos de uso:
-- SELECT * FROM vw_estufas WHERE fk_empresa = 1;
-- SELECT * FROM vw_leituras_por_estufa WHERE fk_estufa = 1 ORDER BY dtHora DESC LIMIT 24;
-- SELECT * FROM vw_leituras_tempo_real WHERE fk_estufa = 1;
-- SELECT * FROM vw_leituras_por_hora WHERE fk_estufa = 1 ORDER BY dia, hora;
-- SELECT * FROM vw_alertas_por_dia WHERE fk_estufa = 1 ORDER BY dia;
-- SELECT * FROM vw_kpis_alertas WHERE fk_estufa = 1;


select * from vw_leituras_tempo_real where fk_estufa = 1;
select * from vw_leituras_por_hora where fk_estufa =1 order by dia, hora;
select * from vw_leituras_por_hora where fk_estufa =1 order by dia;
select * from vw_leituras_por_estufa where fk_estufa = 1 order by dtHora desc;
select * from vw_kpis_alertas where fk_estufa = 1;