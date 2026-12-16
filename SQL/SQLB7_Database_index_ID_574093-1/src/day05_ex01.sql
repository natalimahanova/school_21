explain analyze
select m.pizza_name,
       p.name as pizzeria_name
from menu m
	join pizzeria p
		on m.pizzeria_id = p.id ;

ANALYZE menu;
ANALYZE pizzeria;

--Seq Scan on menu m  (cost=0.00..1.19 rows=19 width=40)
--Планировщик решил, что проще прочитать всю таблицу целиком, чем лезть в индекс.
--Seq Scan on pizzeria p  (cost=0.00..18.10 rows=810 width=40)

/*
Логика планировщика проста: если таблица целиком помещается в одну страницу памяти (а у тебя Buffers: shared hit=1 — то есть вся таблица читается за одно обращение к буферу), то:
Прочитать всю таблицу = 1 операция ввода-вывода.
Прочитать индекс + сходить по нему в таблицу = 2+ операции.
Индекс становится дороже, чем просто прочитать всё. Поэтому PostgreSQL его игнорирует. Это не баг — это оптимизация. */

SET enable_seqscan = off;
-- Важно: SET enable_seqscan = off не отключает seq scan навсегда и не запрещает его. Он просто делает его «очень дорогим» в глазах планировщика.

EXPLAIN ANALYZE
SELECT m.pizza_name,
       p.name AS pizzeria_name
FROM menu m
JOIN pizzeria p ON m.pizzeria_id = p.id;

--  ->  Index Scan using idx_menu_pizzeria_id on menu m  (cost=0.14..12.42 rows=19 width=40) (actual time=0.153..0.160 rows=19.00 loops=1)

SET enable_seqscan = on;  -- вернуть обратно

