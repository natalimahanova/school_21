CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
    pperson varchar DEFAULT 'Dmitriy',
    pprice  numeric DEFAULT 500,
    pdate   date    DEFAULT '2022-01-08')
    RETURNS TABLE (pizzeria_name varchar) AS
$$
BEGIN
    RETURN QUERY
        SELECT DISTINCT pz.name::varchar
        FROM person_visits pv
                 JOIN person p ON p.id = pv.person_id
                 JOIN pizzeria pz ON pz.id = pv.pizzeria_id
                 JOIN menu m ON m.pizzeria_id = pz.id
        WHERE p.name = pperson
          AND pv.visit_date = pdate
          AND m.price < pprice;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800);
SELECT * FROM fnc_person_visits_and_eats_on_date(pperson := 'Anna', pprice := 1300, pdate := '2022-01-01');

-- ПРОВЕРКА
-- На эталонных данных проекта:
--   первый вызов (Dmitriy, 800, 2022-01-08) -> Papa Johns DoDo Pizza
--   второй вызов (Anna, 1300, 2022-01-01)   -> Pizza Hut

-- Ожидается 0 строк: функция совпадает с тем же запросом без функции
(SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800)
 EXCEPT
 SELECT DISTINCT pz.name
 FROM person_visits pv
          JOIN person p ON p.id = pv.person_id
          JOIN pizzeria pz ON pz.id = pv.pizzeria_id
          JOIN menu m ON m.pizzeria_id = pz.id
 WHERE p.name = 'Dmitriy' AND pv.visit_date = '2022-01-08' AND m.price < 800)
UNION ALL
(SELECT DISTINCT pz.name
 FROM person_visits pv
          JOIN person p ON p.id = pv.person_id
          JOIN pizzeria pz ON pz.id = pv.pizzeria_id
          JOIN menu m ON m.pizzeria_id = pz.id
 WHERE p.name = 'Dmitriy' AND pv.visit_date = '2022-01-08' AND m.price < 800
 EXCEPT
 SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800));

-- Ожидается: fnc_person_visits_and_eats_on_date | plpgsql
SELECT p.proname, l.lanname AS language
FROM pg_proc p
         JOIN pg_language l ON l.oid = p.prolang
WHERE p.proname = 'fnc_person_visits_and_eats_on_date';