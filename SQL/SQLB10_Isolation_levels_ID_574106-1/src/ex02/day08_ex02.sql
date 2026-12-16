-- ---------- Session #1 ----------
BEGIN ISOLATION LEVEL REPEATABLE READ;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 

-- ---------- Session #2 ----------
BEGIN ISOLATION LEVEL REPEATABLE READ;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 3.6

-- ---------- Session #1 ----------
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
COMMIT;

-- ---------- Session #2 ----------
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: ERROR: could not serialize access due to concurrent update
COMMIT; 
-- (После ошибки COMMIT фактически выполнит ROLLBACK)

-- ---------- Проверка ----------
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 4
-- Аномалия НЕ произошла. PostgreSQL защитил данные.