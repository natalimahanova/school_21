CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
    RETURNS TABLE (fibonacci_number bigint) AS
$$
    WITH RECURSIVE fib(a, b) AS (
        SELECT 0::bigint, 1::bigint
        UNION ALL
        SELECT b, a + b
        FROM fib
        WHERE b < pstop
    )
    SELECT a
    FROM fib
    WHERE a < pstop;
$$ LANGUAGE sql;

SELECT * FROM fnc_fibonacci(100);
SELECT * FROM fnc_fibonacci();

-- ПРОВЕРКА
-- fnc_fibonacci(100) -> 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89 (12 строк)
-- fnc_fibonacci()    -> 0, 1, 1, 2, 3, 5, 8 (7 строк)
-- Ожидается true, true
SELECT (SELECT array_agg(fibonacci_number ORDER BY fibonacci_number) FROM fnc_fibonacci(100))
           = ARRAY[0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]::bigint[] AS ok_100,
       (SELECT array_agg(fibonacci_number ORDER BY fibonacci_number) FROM fnc_fibonacci())
           = ARRAY[0, 1, 1, 2, 3, 5, 8]::bigint[]                      AS ok_default;