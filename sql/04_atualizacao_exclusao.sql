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
