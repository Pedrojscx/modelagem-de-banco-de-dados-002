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
-- Atividade 2 - Modelagem de Banco de Dados
-- Insercao de dados ficticios

-- Participantes
INSERT INTO participantes (id, nome, email)
VALUES
(1, 'Ana Souza', 'ana@email.com'),
(2, 'Bruno Lima', 'bruno@email.com'),
(3, 'Carla Mendes', 'carla@email.com'),
(4, 'Daniel Costa', 'daniel@email.com'),
(5, 'Eduarda Alves', 'eduarda@email.com'),
(6, 'Felipe Rocha', 'felipe@email.com'),
(7, 'Gabriela Martins', 'gabriela@email.com'),
(8, 'Henrique Silva', 'henrique@email.com'),
(9, 'Isabela Ribeiro', 'isabela@email.com'),
(10, 'Joao Pedro', 'joao@email.com');

-- Eventos
INSERT INTO eventos (id, nome, tipo, data_evento)
VALUES
(1, 'Introducao a Banco de Dados', 'Palestra', '2027-03-10'),
(2, 'Modelagem Relacional', 'Workshop', '2027-03-12'),
(3, 'SQL na Pratica', 'Workshop', '2027-03-15'),
(4, 'Seguranca de Dados', 'Palestra', '2027-03-18');

-- Inscricoes
INSERT INTO inscricoes (id, idparticipante, idevento, data_inscricao, status)
VALUES
(1, 1, 1, '2027-02-01', 'confirmada'),
(2, 1, 2, '2027-02-02', 'pendente'),
(3, 1, 3, '2027-02-03', 'confirmada'),
(4, 2, 1, '2027-02-01', 'confirmada'),
(5, 2, 4, '2027-02-04', 'cancelada'),
(6, 3, 2, '2027-02-02', 'pendente'),
(7, 3, 3, '2027-02-03', 'confirmada'),
(8, 4, 1, '2027-02-05', 'pendente'),
(9, 4, 4, '2027-02-06', 'confirmada'),
(10, 5, 2, '2027-02-07', 'cancelada'),
(11, 6, 3, '2027-02-08', 'pendente'),
(12, 7, 4, '2027-02-09', 'confirmada'),
(13, 8, 1, '2027-02-10', 'pendente'),
(14, 9, 2, '2027-02-11', 'confirmada'),
(15, 10, 3, '2027-02-12', 'cancelada'),
(16, 10, 4, '2027-02-13', 'pendente');
-- Atividade 2 - Modelagem de Banco de Dados
-- Consultas

-- 1. Quais eventos um participante se inscreveu?
SELECT e.nome AS evento
FROM eventos AS e, inscricoes AS i, participantes AS p
WHERE e.id = i.idevento
AND p.id = i.idparticipante
AND p.nome = 'Ana Souza'
ORDER BY e.nome ASC;

-- 2. Quais eventos estao com status pendente para algum inscrito?
SELECT e.nome AS evento, p.nome AS participante, i.status
FROM eventos AS e, inscricoes AS i, participantes AS p
WHERE e.id = i.idevento
AND p.id = i.idparticipante
AND i.status = 'pendente'
ORDER BY e.nome ASC, p.nome ASC;

-- 3. Quais participantes se inscreveram em mais de um evento?
SELECT p.nome AS participante, COUNT(i.idevento) AS quantidade_eventos
FROM participantes AS p, inscricoes AS i
WHERE p.id = i.idparticipante
GROUP BY p.id, p.nome
HAVING COUNT(i.idevento) > 1
ORDER BY p.nome ASC;

-- 4. Quantas pessoas se inscreveram em cada evento?
SELECT e.nome AS evento, COUNT(i.id) AS quantidade_participantes
FROM eventos AS e, inscricoes AS i
WHERE e.id = i.idevento
GROUP BY e.id, e.nome
ORDER BY e.nome ASC;

-- 5. Quantos eventos cada participante se inscreveu?
SELECT p.nome AS participante, COUNT(i.id) AS quantidade_inscricoes
FROM participantes AS p, inscricoes AS i
WHERE p.id = i.idparticipante
GROUP BY p.id, p.nome
ORDER BY p.nome ASC;

-- 6. Quantas inscricoes estao pendentes, confirmadas ou canceladas?
SELECT status, COUNT(id) AS quantidade_inscricoes
FROM inscricoes
GROUP BY status
ORDER BY status ASC;
-- Atividade 2 - Modelagem de Banco de Dados
-- Atualizacao e exclusao

-- Atualizacao: confirma todas as inscricoes de um participante
UPDATE inscricoes AS i
SET status = 'confirmada'
FROM participantes AS p
WHERE i.idparticipante = p.id
AND p.nome = 'Ana Souza';

-- Exclusao: remove a inscricao de um participante em um evento
DELETE FROM inscricoes AS i
USING participantes AS p, eventos AS e
WHERE i.idparticipante = p.id
AND i.idevento = e.id
AND p.nome = 'Ana Souza'
AND e.nome = 'Modelagem Relacional';
