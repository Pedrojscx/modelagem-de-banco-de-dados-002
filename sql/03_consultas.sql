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
