-- Проверка уровня изоляции (по заданию)
SHOW TRANSACTION ISOLATION LEVEL;

-- ---------- Session #1 ----------
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 5

-- ---------- Session #2 ----------
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 5

-- ---------- Session #1 ----------
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
COMMIT;

-- ---------- Session #2 ----------
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
COMMIT;

-- ---------- Проверка ----------
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Ожидаемый вывод: rating = 3.6
-- Аномалия: изменение из Session #1 (на 4) было потеряно.