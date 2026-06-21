// ============================================
// PROJETO: Grafo de Conhecimento - Serviço de Streaming
// Entidades: User, Movie, Series, Genre, Actor, Director
// Relacionamentos: WATCHED (rating), ACTED_IN, DIRECTED, IN_GENRE
// ============================================

// ===== CONSTRAINTS (UNIQUE para IDs) =====
CREATE CONSTRAINT user_id IF NOT EXISTS FOR (u:User) REQUIRE u.id IS UNIQUE;
CREATE CONSTRAINT movie_id IF NOT EXISTS FOR (m:Movie) REQUIRE m.id IS UNIQUE;
CREATE CONSTRAINT series_id IF NOT EXISTS FOR (s:Series) REQUIRE s.id IS UNIQUE;
CREATE CONSTRAINT genre_id IF NOT EXISTS FOR (g:Genre) REQUIRE g.id IS UNIQUE;
CREATE CONSTRAINT actor_id IF NOT EXISTS FOR (a:Actor) REQUIRE a.id IS UNIQUE;
CREATE CONSTRAINT director_id IF NOT EXISTS FOR (d:Director) REQUIRE d.id IS UNIQUE;

// ===== USUÁRIOS (10) =====
CREATE (u1:User {id: 1, nome: "Heber", idade: 28});
CREATE (u2:User {id: 2, nome: "Priscilla", idade: 26});
CREATE (u3:User {id: 3, nome: "Lucas", idade: 31});
CREATE (u4:User {id: 4, nome: "Mariana", idade: 24});
CREATE (u5:User {id: 5, nome: "João", idade: 35});
CREATE (u6:User {id: 6, nome: "Carla", idade: 29});
CREATE (u7:User {id: 7, nome: "Rafael", idade: 22});
CREATE (u8:User {id: 8, nome: "Beatriz", idade: 27});
CREATE (u9:User {id: 9, nome: "Felipe", idade: 33});
CREATE (u10:User {id: 10, nome: "Aline", idade: 30});

// ===== GÊNEROS =====
CREATE (g1:Genre {id: 1, nome: "Ação"});
CREATE (g2:Genre {id: 2, nome: "Drama"});
CREATE (g3:Genre {id: 3, nome: "Ficção Científica"});
CREATE (g4:Genre {id: 4, nome: "Comédia"});
CREATE (g5:Genre {id: 5, nome: "Suspense"});

// ===== ATORES =====
CREATE (a1:Actor {id: 1, nome: "Leonardo DiCaprio"});
CREATE (a2:Actor {id: 2, nome: "Scarlett Johansson"});
CREATE (a3:Actor {id: 3, nome: "Millie Bobby Brown"});
CREATE (a4:Actor {id: 4, nome: "Pedro Pascal"});
CREATE (a5:Actor {id: 5, nome: "Zendaya"});

// ===== DIRETORES =====
CREATE (d1:Director {id: 1, nome: "Christopher Nolan"});
CREATE (d2:Director {id: 2, nome: "Denis Villeneuve"});
CREATE (d3:Director {id: 3, nome: "The Duffer Brothers"});

// ===== FILMES E SÉRIES (10 no total) =====
CREATE (m1:Movie {id: 1, titulo: "Inception", ano: 2010});
CREATE (m2:Movie {id: 2, titulo: "Duna", ano: 2021});
CREATE (m3:Movie {id: 3, titulo: "Oppenheimer", ano: 2023});
CREATE (m4:Movie {id: 4, titulo: "The Avengers", ano: 2012});
CREATE (m5:Movie {id: 5, titulo: "Interestelar", ano: 2014});
CREATE (s1:Series {id: 6, titulo: "Stranger Things", ano: 2016});
CREATE (s2:Series {id: 7, titulo: "The Mandalorian", ano: 2019});
CREATE (s3:Series {id: 8, titulo: "Euphoria", ano: 2019});
CREATE (m6:Movie {id: 9, titulo: "Lucy", ano: 2014});
CREATE (s4:Series {id: 10, titulo: "Dark", ano: 2017});

// ===== RELACIONAMENTOS: ACTED_IN =====
MATCH (a:Actor {id: 1}), (m:Movie {id: 1}) CREATE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {id: 1}), (m:Movie {id: 3}) CREATE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {id: 2}), (m:Movie {id: 4}) CREATE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {id: 2}), (m:Movie {id: 9}) CREATE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {id: 3}), (s:Series {id: 6}) CREATE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {id: 4}), (m:Movie {id: 2}) CREATE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {id: 4}), (s:Series {id: 7}) CREATE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {id: 5}), (s:Series {id: 8}) CREATE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {id: 5}), (m:Movie {id: 2}) CREATE (a)-[:ACTED_IN]->(m);

// ===== RELACIONAMENTOS: DIRECTED =====
MATCH (d:Director {id: 1}), (m:Movie {id: 1}) CREATE (d)-[:DIRECTED]->(m);
MATCH (d:Director {id: 1}), (m:Movie {id: 3}) CREATE (d)-[:DIRECTED]->(m);
MATCH (d:Director {id: 1}), (m:Movie {id: 5}) CREATE (d)-[:DIRECTED]->(m);
MATCH (d:Director {id: 2}), (m:Movie {id: 2}) CREATE (d)-[:DIRECTED]->(m);
MATCH (d:Director {id: 3}), (s:Series {id: 6}) CREATE (d)-[:DIRECTED]->(s);

// ===== RELACIONAMENTOS: IN_GENRE =====
MATCH (m:Movie {id: 1}), (g:Genre {id: 3}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 1}), (g:Genre {id: 5}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 2}), (g:Genre {id: 3}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 3}), (g:Genre {id: 2}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 4}), (g:Genre {id: 1}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 5}), (g:Genre {id: 3}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (s:Series {id: 6}), (g:Genre {id: 5}) CREATE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {id: 6}), (g:Genre {id: 3}) CREATE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {id: 7}), (g:Genre {id: 1}) CREATE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {id: 8}), (g:Genre {id: 2}) CREATE (s)-[:IN_GENRE]->(g);
MATCH (m:Movie {id: 9}), (g:Genre {id: 1}) CREATE (m)-[:IN_GENRE]->(g);
MATCH (s:Series {id: 10}), (g:Genre {id: 5}) CREATE (s)-[:IN_GENRE]->(g);

// ===== RELACIONAMENTOS: WATCHED (com rating) =====
MATCH (u:User {id: 1}), (m:Movie {id: 1}) CREATE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {id: 1}), (s:Series {id: 6}) CREATE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {id: 2}), (m:Movie {id: 2}) CREATE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {id: 2}), (s:Series {id: 8}) CREATE (u)-[:WATCHED {rating: 3}]->(s);
MATCH (u:User {id: 3}), (m:Movie {id: 3}) CREATE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:User {id: 4}), (s:Series {id: 6}) CREATE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:User {id: 5}), (m:Movie {id: 4}) CREATE (u)-[:WATCHED {rating: 3}]->(m);
MATCH (u:User {id: 6}), (m:Movie {id: 5}) CREATE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {id: 7}), (s:Series {id: 7}) CREATE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {id: 8}), (m:Movie {id: 1}) CREATE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:User {id: 9}), (s:Series {id: 10}) CREATE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:User {id: 10}), (m:Movie {id: 9}) CREATE (u)-[:WATCHED {rating: 2}]->(m);
MATCH (u:User {id: 1}), (m:Movie {id: 5}) CREATE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {id: 3}), (s:Series {id: 7}) CREATE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {id: 5}), (s:Series {id: 6}) CREATE (u)-[:WATCHED {rating: 5}]->(s);

// ===== VALIDAÇÃO (rode após popular o banco) =====
// MATCH (n) RETURN labels(n) AS tipo, count(n) AS total ORDER BY total DESC;
