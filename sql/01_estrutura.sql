-- Atividade 2 - Modelagem de Banco de Dados
-- Estrutura das tabelas

DROP TABLE IF EXISTS inscricoes;
DROP TABLE IF EXISTS eventos;
DROP TABLE IF EXISTS participantes;

CREATE TABLE participantes (
    id INTEGER NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE eventos (
    id INTEGER NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    data_evento DATE NOT NULL
);

CREATE TABLE inscricoes (
    id INTEGER NOT NULL PRIMARY KEY,
    idparticipante INTEGER NOT NULL,
    idevento INTEGER NOT NULL,
    data_inscricao DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (idparticipante) REFERENCES participantes(id),
    FOREIGN KEY (idevento) REFERENCES eventos(id)
);
