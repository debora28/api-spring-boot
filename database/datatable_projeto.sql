
###ALUNA: DÉBORA CALDAS

DROP DATABASE IF EXISTS SGP;
CREATE DATABASE IF NOT EXISTS SGP; #'SGP é a sigla do Sistema de Gestão de Projetos'

USE SGP;

CREATE TABLE IF NOT EXISTS usuarios (
    idusuarios INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) NOT NULL COMMENT 'Cadastro de pessoa física',
    email VARCHAR(255) NOT NULL COMMENT 'E-mail para acesso',
    senha VARCHAR(255) NOT NULL,
    data_nascimento DATE NOT NULL,
    status VARCHAR(10) NOT NULL,
    PRIMARY KEY (idusuarios)
);
#ALTER TABLE usuarios
#	ADD PRIMARY KEY (idusuarios);
CREATE INDEX cpf ON usuarios(cpf);
CREATE INDEX email ON usuarios(email);

CREATE TABLE IF NOT EXISTS projetos (
    idprojetos INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT NULL,
    data_inicio DATE NOT NULL,
    data_conclusao DATE NULL,
    status VARCHAR(10) NOT NULL,
    idusuarios INT NOT NULL,
    PRIMARY KEY(idprojetos),
    FOREIGN KEY (idusuarios) REFERENCES usuarios(idusuarios)
);
#ALTER TABLE projetos
#	ADD PRIMARY KEY(idprojetos);
#ALTER TABLE projetos 
#	ADD FOREIGN KEY (idusuarios) REFERENCES usuarios(idusuarios);
CREATE INDEX idusuarios ON projetos(idusuarios);

CREATE TABLE IF NOT EXISTS tarefas (
    idtarefas INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NULL,
    data_criacao DATE NOT NULL,
    data_conclusao DATE NULL,
    prioridade VARCHAR(10) NOT NULL,
    status VARCHAR(10) NOT NULL,
    idprojetos INT NULL,
    idusuarios INT NULL,
    PRIMARY KEY (idtarefas),
    FOREIGN KEY (idprojetos) REFERENCES projetos(idprojetos),
    FOREIGN KEY (idusuarios) REFERENCES usuarios(idusuarios)
);
#ALTER TABLE tarefas
#	ADD PRIMARY KEY (idtarefas);
#ALTER TABLE tarefas 
#	ADD FOREIGN KEY (idprojetos) REFERENCES projetos(idprojetos),
#   ADD FOREIGN KEY (idusuarios) REFERENCES usuarios(idusuarios);
CREATE INDEX idprojetos ON tarefas(idprojetos);
CREATE INDEX idusuarios ON tarefas(idusuarios);

