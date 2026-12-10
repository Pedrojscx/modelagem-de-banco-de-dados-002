-- Atividade 2 - Modelagem de Banco de Dados
-- Atualizacao e exclusao

-- Atualizacao: confirma todas as inscricoes de um participante
UPDATE inscricoes AS i
SET status = 'confirmada'
FROM participantes AS p
WHERE i.idparticipante = p.id
AND p.nome = 'Ana Souza';
