WITH RECURSIVE arbol AS(
SELECT unit_id, parent_unit_id, unit_name, 0 AS deep,
ARRAY[unit_id] AS ruta
FROM core.review_units WHERE unit_id=4
UNION ALL
SELECT u.unit_id, u.parent_unit_id, u.unit_name,
a.deep+1, a.ruta||u.unit_id
FROM core.review_units u JOIN arbol a
ON u.unit_id = a.parent_unit_id)

SELECT unit_id, unit_name, deep, ruta FROM
arbol ORDER BY ruta;
