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
