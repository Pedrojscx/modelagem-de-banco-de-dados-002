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
