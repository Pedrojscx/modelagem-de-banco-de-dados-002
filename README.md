# Atividade 2 · Modelagem de Banco de Dados

**Banco de dados relacional para gestão de eventos técnicos e inscrições.**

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

## Respostas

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

| participante | quantidade_inscricoes </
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
| João Pedro | 2 |

**6. Quantas inscrições estão pendentes, confirmadas ou canceladas?**

| status | quantidade_inscritos |
|---|---|
| cancelada | 3 |
| confirmada | 7 |
| pendente | 6 |

## Atualização e exclusão

**Atualizar o status das inscrições de um determinado participante.** 

```sql
-- sql/04_atualizacao_exclusao.sql
ATUALIZAR inscritos COMO i
SET status = 'confirmada'
Participantes do DOS AS p
ONDE i.idparticipante = p.id
E p.nome = 'Ana Souza';
```

**Removedor uma inscrição de um determinado participante.** 

```sql
-- sql/04_atualizacao_exclusao.sql
EXCLUIR DE inscricos COMO i
Participantes da USANDO AS p, eventos AS e
ONDE i.idparticipante = p.id
E i.idevento = e.id
E p.nome = 'Ana Souza'
E e.nome = 'Modelagem Relacional';


## Estrutura

```
modelagem-de-banco-de-dados-002/
├── sql/
│ ├── 01_estrutura.sql # criação das tabelas e relacionamentos
│ ├── 02_dados.sql # participantes, eventos e inscrições fictícias
│ ├── 03_consultas.sql # como seis consultas pedidas
│ └── 04_atualizacao_exclusao.sql # UPDATE e DELETE com critérios
├── entrega.sql # arquivo único da entrega, junção dos quatro
└── LEIA-ME.md
```

---

<dividir alinhar="centro"><sub>Atividade 2 · Modelo de Banco de Dados · Pedro Lucas · 2026</sub></dividir>
