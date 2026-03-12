CREATE CONSTRAINT FOR (u:Usuario) REQUIRE u.id IS UNIQUE;
CREATE CONSTRAINT FOR (f:Filme) REQUIRE f.id IS UNIQUE;
CREATE CONSTRAINT FOR (s:Serie) REQUIRE s.id IS UNIQUE;
CREATE CONSTRAINT FOR (a:Ator) REQUIRE a.id IS UNIQUE;
CREATE CONSTRAINT FOR (d:Diretor) REQUIRE d.id IS UNIQUE;
CREATE CONSTRAINT FOR (g:Genero) REQUIRE g.id IS UNIQUE;

UNWIND [
  {id: 1, nome: 'Renato'}, {id: 2, nome: 'Ana'}, {id: 3, nome: 'Bruno'}, 
  {id: 4, nome: 'Carla'}, {id: 5, nome: 'Diego'}, {id: 6, nome: 'Elena'}, 
  {id: 7, nome: 'Fabio'}, {id: 8, nome: 'Gisele'}, {id: 9, nome: 'Hugo'}, {id: 10, nome: 'Iris'}
] AS user
MERGE (u:Usuario {id: user.id}) SET u.nome = user.nome;

MERGE (g1:Genero {id: 1, nome: 'Ficção Científica'});
MERGE (g2:Genero {id: 2, nome: 'Drama'});
MERGE (g3:Genero {id: 3, nome: 'Ação'});

MERGE (f1:Filme {id: 1, titulo: 'Inception'});
MERGE (f2:Filme {id: 2, titulo: 'Interstellar'});
MERGE (f3:Filme {id: 3, titulo: 'The Dark Knight'});
MERGE (f4:Filme {id: 4, titulo: 'The Godfather'});
MERGE (f5:Filme {id: 5, titulo: 'Pulp Fiction'});
MERGE (f6:Filme {id: 6, titulo: 'The Matrix'});
MERGE (f7:Filme {id: 7, titulo: 'Parasite'});
MERGE (f8:Filme {id: 8, titulo: 'Gladiator'});
MERGE (f9:Filme {id: 9, titulo: 'Avengers: Endgame'});
MERGE (f10:Filme {id: 10, titulo: 'The Whale'});

MERGE (s1:Serie {id: 1, titulo: 'Breaking Bad'});
MERGE (s2:Serie {id: 2, titulo: 'Dark'});
MERGE (s3:Serie {id: 3, titulo: 'Succession'});

MERGE (a1:Ator {id: 1, nome: 'Leonardo DiCaprio'});
MERGE (a2:Ator {id: 2, nome: 'Cillian Murphy'});
MERGE (d1:Diretor {id: 1, nome: 'Christopher Nolan'});
MERGE (d2:Diretor {id: 2, nome: 'Quentin Tarantino'});

MATCH (f1:Filme {titulo: 'Inception'}), (g1:Genero {nome: 'Ficção Científica'}) MERGE (f1)-[:NO_GENERO]->(g1);
MATCH (f2:Filme {titulo: 'Interstellar'}), (g1:Genero {nome: 'Ficção Científica'}) MERGE (f2)-[:NO_GENERO]->(g1);
MATCH (f7:Filme {titulo: 'Parasite'}), (g2:Genero {nome: 'Drama'}) MERGE (f7)-[:NO_GENERO]->(g2);

MATCH (a1:Ator {nome: 'Leonardo DiCaprio'}), (f1:Filme {titulo: 'Inception'}) MERGE (a1)-[:ATUOU_EM]->(f1);
MATCH (d1:Diretor {nome: 'Christopher Nolan'}), (f1:Filme {titulo: 'Inception'}) MERGE (d1)-[:DIRIGIU]->(f1);
MATCH (d1:Diretor {nome: 'Christopher Nolan'}), (f3:Filme {titulo: 'The Dark Knight'}) MERGE (d1)-[:DIRIGIU]->(f3);

MATCH (u1:Usuario {id: 1}), (f1:Filme {id: 1}) MERGE (u1)-[:ASSISTIU]->(f1);
MATCH (u2:Usuario {id: 2}), (f2:Filme {id: 2}) MERGE (u2)-[:ASSISTIU]->(f2);
MATCH (u3:Usuario {id: 3}), (s1:Serie {id: 1}) MERGE (u3)-[:ASSISTIU]->(s1);
MATCH (u4:Usuario {id: 4}), (f1:Filme {id: 1}) MERGE (u4)-[:ASSISTIU]->(f1);
MATCH (u5:Usuario {id: 5}), (f3:Filme {id: 3}) MERGE (u5)-[:ASSISTIU]->(f3);
MATCH (u6:Usuario {id: 6}), (s2:Serie {id: 2}) MERGE (u6)-[:ASSISTIU]->(s2);
MATCH (u7:Usuario {id: 7}), (f5:Filme {id: 5}) MERGE (u7)-[:ASSISTIU]->(f5);
MATCH (u8:Usuario {id: 8}), (f6:Filme {id: 6}) MERGE (u8)-[:ASSISTIU]->(f6);
MATCH (u9:Usuario {id: 9}), (f7:Filme {id: 7}) MERGE (u9)-[:ASSISTIU]->(f7);
MATCH (u10:Usuario {id: 10}), (s3:Serie {id: 3}) MERGE (u10)-[:ASSISTIU]->(s3);
