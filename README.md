# Atividade 2 · Modelagem de Banco de Dados

**Banco de dados relacional para gestão de eventos técnicos e inscrições.**

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?style=flat-square&logo=postgresql&logoColor=white)
![pgAdmin](https://img.shields.io/badge/executável%20no-pgAdmin-336791?style=flat-square)
![FATEC Jacareí](https://img.shields.io/badge/FATEC-Jacareí-a6192e?style=flat-square)
![Idioma](https://img.shields.io/badge/idioma-pt--BR-13204a?style=flat-square)

---

> [!NOTE]
> Atividade acadêmica da disciplina de Modelagem de Banco de Dados (FATEC, curso de Desenvolvimento de Software Multiplataforma). A entrega pedida é um único arquivo texto com todos os comandos executáveis no pgAdmin: [`entrega.sql`](entrega.sql). Os mesmos comandos também estão separados por etapa na pasta [`sql/`](sql) para facilitar a leitura.

O sistema cadastra participantes e eventos técnicos (palestras e workshops) e registra as inscrições dos participantes nos eventos, cada uma com o status `pendente`, `confirmada` ou `cancelada`. O script cria as tabelas, insere dados fictícios pensados para que todas as consultas retornem resultado, responde às perguntas do enunciado e termina com uma atualização e uma exclusão.

## Modelo

```mermaid
erDiagram
    participantes ||--o{ inscricoes : "faz"
    eventos ||--o{ inscricoes : "recebe"
    participantes {
        INTEGER id PK
        VARCHAR nome
        VARCHAR email
    }
    eventos {
        INTEGER id PK
        VARCHAR nome
        VARCHAR tipo
        DATE data_evento
    }
    inscricoes {
        INTEGER id PK
        INTEGER idparticipante FK
        INTEGER idevento FK
        DATE data_inscricao
        VARCHAR status
    }
```

`inscricoes` é a tabela associativa da relação muitos para muitos entre participantes e eventos. Os dados inseridos são 10 participantes, 4 eventos e 16 inscrições.

## Respostas às perguntas

Os resultados abaixo foram obtidos executando o script em um PostgreSQL 16, antes da atualização e da exclusão.

**1. Quais eventos um participante se inscreveu?** (exemplo com Ana Souza)

| evento |
|---|
| Introducao a Banco de Dados |
| Modelagem Relacional |
| SQL na Pratica |

**2. Quais eventos estão com status pendente para algum inscrito?**

| evento | participante | status |
|---|---|---|
| Introducao a Banco de Dados | Daniel Costa | pendente |
| Introducao a Banco de Dados | Henrique Silva | pendente |
| Modelagem Relacional | Ana Souza | pendente |
| Modelagem Relacional | Carla Mendes | pendente |
| SQL na Pratica | Felipe Rocha | pendente |
| Seguranca de Dados | Joao Pedro | pendente |

**3. Quais participantes se inscreveram em mais de um evento?**

| participante | quantidade_eventos |
|---|---|
| Ana Souza | 3 |
| Bruno Lima | 2 |
| Carla Mendes | 2 |
| Daniel Costa | 2 |
| Joao Pedro | 2 |

**4. Quantas pessoas se inscreveram em cada evento?**

| evento | quantidade_participantes |
|---|---|
| Introducao a Banco de Dados | 4 |
| Modelagem Relacional | 4 |
| SQL na Pratica | 4 |
| Seguranca de Dados | 4 |

**5. Quantos eventos cada participante se inscreveu?**

| participante | quantidade_inscricoes |
|---|---|
| Ana Souza | 3 |
| Bruno Lima | 2 |
| Carla Mendes | 2 |
| Daniel Costa | 2 |
| Eduarda Alves | 1 |
| Felipe Rocha | 1 |
| Gabriela Martins | 1 |
| Henrique Silva | 1 |
| Isabela Ribeiro | 1 |
| Joao Pedro | 2 |

**6. Quantas inscrições estão pendentes, confirmadas ou canceladas?**

| status | quantidade_inscricoes |
|---|---|
| cancelada | 3 |
| confirmada | 7 |
| pendente | 6 |

## Atualização e exclusão

**Atualizar o status das inscrições de um determinado participante.** O critério escolhido foi confirmar todas as inscrições de Ana Souza, localizando o participante pelo nome com `UPDATE ... FROM`. Resultado: `UPDATE 3`.

```sql
-- sql/04_atualizacao_exclusao.sql
UPDATE inscricoes AS i
SET status = 'confirmada'
FROM participantes AS p
WHERE i.idparticipante = p.id
AND p.nome = 'Ana Souza';
```

**Remover a inscrição de um determinado participante.** O critério escolhido foi remover apenas a inscrição de Ana Souza no evento Modelagem Relacional, cruzando participante e evento com `DELETE ... USING`. Resultado: `DELETE 1`.

```sql
-- sql/04_atualizacao_exclusao.sql
DELETE FROM inscricoes AS i
USING participantes AS p, eventos AS e
WHERE i.idparticipante = p.id
AND i.idevento = e.id
AND p.nome = 'Ana Souza'
AND e.nome = 'Modelagem Relacional';
```

## Como executar

1. Abra o pgAdmin e conecte em um banco PostgreSQL.
2. Abra o Query Tool, carregue o arquivo `entrega.sql` e execute o script inteiro.

O script começa com `DROP TABLE IF EXISTS`, então pode ser executado mais de uma vez sem erro. Também é possível executar os arquivos de `sql/` um a um, na ordem numérica.

Se algum arquivo de `sql/` for alterado, o `entrega.sql` é regenerado com:

```
cat sql/*.sql > entrega.sql
```

## Estrutura

```
modelagem-de-banco-de-dados-002/
├── sql/
│   ├── 01_estrutura.sql             # criação das tabelas e relacionamentos
│   ├── 02_dados.sql                 # participantes, eventos e inscrições fictícios
│   ├── 03_consultas.sql             # as seis consultas pedidas
│   └── 04_atualizacao_exclusao.sql  # UPDATE e DELETE com critérios
├── entrega.sql                      # arquivo único da entrega, junção dos quatro acima
└── README.md
```

---

<div align="center"><sub>Atividade 2 · Modelagem de Banco de Dados · Pedro Lucas · 2026</sub></div>
