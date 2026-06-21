# Grafo de Conhecimento — Serviço de Streaming (Neo4j)

Modelo e implementação de um grafo de conhecimento para um serviço de streaming, desenvolvido no **Neo4j AuraDB** como parte do desafio prático de modelagem de grafos.

## 📌 Sobre o projeto

O objetivo foi modelar e popular um pequeno grafo de conhecimento que represente as relações entre usuários, conteúdos audiovisuais (filmes e séries), gêneros, atores e diretores — simulando a estrutura de dados de uma plataforma de streaming.

## 🧩 Modelo de dados

### Entidades (Nós)

| Nó | Descrição |
|---|---|
| `User` | Usuário da plataforma |
| `Movie` | Filme disponível no catálogo |
| `Series` | Série disponível no catálogo |
| `Genre` | Gênero associado a filmes e séries |
| `Actor` | Ator que atuou em filmes/séries |
| `Director` | Diretor responsável por filmes/séries |

### Relacionamentos

| Relacionamento | Direção | Propriedades | Descrição |
|---|---|---|---|
| `WATCHED` | `User` → `Movie`/`Series` | `rating` | Usuário assistiu e avaliou o conteúdo |
| `ACTED_IN` | `Actor` → `Movie`/`Series` | — | Ator participou do elenco |
| `DIRECTED` | `Director` → `Movie`/`Series` | — | Diretor dirigiu o conteúdo |
| `IN_GENRE` | `Movie`/`Series` → `Genre` | — | Conteúdo pertence a um gênero |

### Diagrama

O modelo visual do grafo está disponível em [`diagrama_grafo_streaming.excalidraw`](./diagrama_grafo_streaming.excalidraw).

```
(User) --WATCHED {rating}--> (Movie)
(User) --WATCHED {rating}--> (Series)
(Actor) --ACTED_IN--> (Movie)
(Actor) --ACTED_IN--> (Series)
(Director) --DIRECTED--> (Movie)
(Director) --DIRECTED--> (Series)
(Movie) --IN_GENRE--> (Genre)
(Series) --IN_GENRE--> (Genre)
```

## 🛠️ Implementação

O script [`streaming_graph.cypher`](./streaming_graph.cypher) contém:

1. **Constraints de unicidade** para o campo `id` de cada entidade, garantindo integridade dos dados
2. **População do banco** com:
   - 10 usuários
   - 10 títulos no total (6 filmes + 4 séries)
   - 5 gêneros
   - 5 atores
   - 3 diretores
3. **Criação de todos os relacionamentos** entre as entidades, incluindo avaliações (`rating`) de 2 a 5 nos relacionamentos `WATCHED`

## ▶️ Como executar

1. Crie uma instância gratuita no [Neo4j AuraDB](https://neo4j.com/cloud/aura/)
2. Abra o **Neo4j Browser** (ou a aba "Consulta" no Aura)
3. Copie todo o conteúdo de `streaming_graph.cypher`
4. Cole no editor de consulta e execute

### Validação

Após a execução, rode a query abaixo para confirmar que todos os nós foram criados corretamente:

```cypher
MATCH (n) RETURN labels(n) AS tipo, count(n) AS total ORDER BY total DESC;
```

**Resultado esperado:**

```
User      → 10
Movie     → 6
Genre     → 5
Actor     → 5
Series    → 4
Director  → 3
```

## 🔍 Exemplos de consultas

**Filmes/séries assistidos por um usuário, com nota:**
```cypher
MATCH (u:User {nome: "Heber"})-[w:WATCHED]->(conteudo)
RETURN conteudo.titulo, w.rating
```

**Atores que atuaram em conteúdos de Ficção Científica:**
```cypher
MATCH (a:Actor)-[:ACTED_IN]->(c)-[:IN_GENRE]->(g:Genre {nome: "Ficção Científica"})
RETURN DISTINCT a.nome, c.titulo
```

**Recomendação simples — conteúdos do mesmo gênero assistidos por outros usuários:**
```cypher
MATCH (u:User {nome: "Heber"})-[:WATCHED]->(c1)-[:IN_GENRE]->(g)<-[:IN_GENRE]-(c2)
WHERE NOT (u)-[:WATCHED]->(c2)
RETURN DISTINCT c2.titulo, g.nome
```

## 🧰 Stack

- **Neo4j AuraDB** — banco de dados de grafos (cloud, free tier)
- **Cypher** — linguagem de consulta

## 📂 Estrutura do repositório

```
.
├── streaming_graph.cypher       # Script de criação e população do grafo
├── diagrama_grafo_streaming.excalidraw   # Diagrama do modelo de dados
└── README.md                     # Este arquivo
```

## 👤 Autor

**Heber Conrado**
Desenvolvedor e founder da Autonomous Systems Co. (ASC)
[LinkedIn](https://linkedin.com) · [GitHub](https://github.com/HeberConrado)

---

*Projeto desenvolvido como parte da trilha de estudos em Neo4j e bancos de dados orientados a grafos.*
