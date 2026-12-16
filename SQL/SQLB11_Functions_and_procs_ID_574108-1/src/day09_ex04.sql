DROP FUNCTION IF EXISTS fnc_persons_female();
DROP FUNCTION IF EXISTS fnc_persons_male();

CREATE OR REPLACE FUNCTION fnc_persons_female()
    RETURNS SETOF v_persons_female AS
$$
    SELECT *
    FROM v_persons_female;
$$ LANGUAGE sql;

CREATE OR REPLACE FUNCTION fnc_persons_male()
    RETURNS SETOF v_persons_male AS
$$
    SELECT *
    FROM v_persons_male;
$$ LANGUAGE sql;

SELECT * FROM fnc_persons_male();
SELECT * FROM fnc_persons_female();

-- ПРОВЕРКА
-- Ожидается 0 строк: функции возвращают ровно то же, что и представления
(SELECT * FROM fnc_persons_male() EXCEPT SELECT * FROM v_persons_male)
UNION ALL
(SELECT * FROM v_persons_male EXCEPT SELECT * FROM fnc_persons_male())
UNION ALL
(SELECT * FROM fnc_persons_female() EXCEPT SELECT * FROM v_persons_female)
UNION ALL
(SELECT * FROM v_persons_female EXCEPT SELECT * FROM fnc_persons_female());

-- Ожидается: language = sql у обеих функций
SELECT p.proname, l.lanname AS language
FROM pg_proc p
         JOIN pg_language l ON l.oid = p.prolang
WHERE p.proname IN ('fnc_persons_male', 'fnc_persons_female');