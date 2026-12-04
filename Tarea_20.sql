WITH RECURSIVE arbol AS(
SELECT unit_id, parent_unit_id, unit_name 0 AS
deep, ARRAY[unit_id] AS ruta
FROM core.review_units
WHERE unit_id = 4
UNION ALL
SELECT u.unit_id, u.parent_unit_id, u.unit_name,
a.deep+1, a.ruta || u.unit_id
FROM core.review_units u
JOIN arbol a ON u.unit_id = a.parent_unit_id)
CYCLE unit_id SET es_ciclo USING camino
SELECT
  COUNT(*) AS visited_rows,
  MAX(deep) AS max_depth,
  COUNT(*) FILTER (WHERE es_ciclo) AS cycle rows
  FROM arbol;
----
WITH RECURSIVE
edges(src, dst) AS (VALUES (1,2),(2,3),(3,1),(1,4)),
walk AS (
 SELECT 1 AS id, 0 AS depth
 UNION ALL
 SELECT e.dst, w.depth+1
 FROM walk w
 JOIN edges e ON e.src = w.id)
CYCLE id SET is_cycle USING path
SELECT COUNT(*) AS visited_rows, MAX(depth) AS
max_depth, COUNT(*) FILTER(WHERE is_cycle) AS
cycle_rows FROM walk;
