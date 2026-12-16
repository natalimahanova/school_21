DROP FUNCTION IF EXISTS fnc_persons_female();
DROP FUNCTION IF EXISTS fnc_persons_male();

CREATE OR REPLACE FUNCTION fnc_persons(pgender varchar DEFAULT 'female')
    RETURNS SETOF person AS
$$
    SELECT *
    FROM person
    WHERE gender = pgender;
$$ LANGUAGE sql;

SELECT * FROM fnc_persons(pgender := 'male');
SELECT * FROM fnc_persons();

-- ПРОВЕРКА
-- Ожидается 0 строк: функции из ex04 удалены
SELECT proname FROM pg_proc WHERE proname IN ('fnc_persons_male', 'fnc_persons_female');

-- Ожидается 0 строк: вызов без параметра равен вызову с 'female'
(SELECT * FROM fnc_persons() EXCEPT SELECT * FROM fnc_persons('female'))
UNION ALL
(SELECT * FROM fnc_persons('female') EXCEPT SELECT * FROM fnc_persons());

-- Ожидается true: мужчины + женщины = все люди
SELECT (SELECT count(*) FROM fnc_persons('male'))
     + (SELECT count(*) FROM fnc_persons()) = (SELECT count(*) FROM person) AS all_covered;

-- Ожидается: fnc_persons | sql
SELECT p.proname, l.lanname AS language
FROM pg_proc p
         JOIN pg_language l ON l.oid = p.prolang
WHERE p.proname = 'fnc_persons';