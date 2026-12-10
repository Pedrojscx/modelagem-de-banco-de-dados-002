-- Atividade 2 - Modelagem de Banco de Dados
-- Consultas

-- 1. Quais eventos um participante se inscreveu?
SELECT e.nome AS evento
FROM eventos AS e, inscricoes AS i, participantes AS p
WHERE e.id = i.idevento
AND p.id = i.idparticipante
AND p.nome = 'Ana Souza'
ORDER BY e.nome ASC;
