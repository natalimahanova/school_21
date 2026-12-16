CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[])
    RETURNS numeric AS
$$
    SELECT min(x)
    FROM unnest(arr) AS x;
$$ LANGUAGE sql;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);

-- ПРОВЕРКА
-- Ожидается -1.0
SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]) AS expected_minus_1;
-- Ожидается 7 (один элемент)
SELECT func_minimum(7) AS expected_7;
-- Ожидается -100 (обычная передача аргументов через запятую)
SELECT func_minimum(3, -100, 0, 42) AS expected_minus_100;