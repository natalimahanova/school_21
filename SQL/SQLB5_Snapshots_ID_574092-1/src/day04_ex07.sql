SELECT *
FROM person_visits ;

DELETE FROM person_visits
WHERE id = 22 ;

INSERT INTO person_visits 
SELECT (SELECT MAX(id) FROM person_visits) + 1 as id,
       p.id as person_id, 
       pz.id as pizzeria_id, 
       '2022-01-08'::date as visit_date
FROM person p
	CROSS JOIN pizzeria pz
	JOIN menu m 
		ON m.pizzeria_id = pz.id 
		AND m.price < 800
WHERE p.name = 'Dmitriy'
  AND pz.name NOT IN (SELECT pizzeria_name FROM mv_dmitriy_visits_and_eats)
LIMIT 1;

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;
