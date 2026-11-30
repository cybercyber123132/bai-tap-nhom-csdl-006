CREATE
 (an:User {name:'An'}), (binh:User {name:'Bình'}), (chi:User {name:'Chi'}),
 (dung:User {name:'Dũng'}), (em:User {name:'Em'}),
 (p1:Product {name:'Tai nghe'}), (p2:Product {name:'Chuột'}),
 (p3:Product {name:'Bàn phím'}),
 (an)-[:FRIEND]->(binh), (binh)-[:FRIEND]->(chi),
 (chi)-[:FRIEND]->(dung), (an)-[:FRIEND]->(em),
 (an)-[:BOUGHT]->(p1), (em)-[:BOUGHT]->(p1),
 (binh)-[:BOUGHT]->(p2), (chi)-[:BOUGHT]->(p3);

MATCH (n)-[r]->(m) RETURN n, r, m;

MATCH (:User {name:'An'})-[:FRIEND]-(f) RETURN f.name;

MATCH (a:User {name:'An'})-[:FRIEND*2]-(fof)
WHERE fof <> a AND NOT (a)-[:FRIEND]-(fof)
RETURN DISTINCT fof.name;

MATCH (a:User {name:'An'})-[:FRIEND]-(f)-[:BOUGHT]->(p)
WHERE NOT (a)-[:BOUGHT]->(p)
RETURN p.name AS sanPham, count(f) AS soBanDaMua
ORDER BY soBanDaMua DESC;

MATCH path = shortestPath(
  (a:User {name:'An'})-[:FRIEND*..6]-(d:User {name:'Dũng'}))
RETURN path;
