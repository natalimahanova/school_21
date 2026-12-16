--UNIQUE INDEX гарантирует, что комбинация значений в индексируемых столбцах не повторяется. 
--То есть в таблице menu не может быть двух строк с одинаковой парой (pizzeria_id, pizza_name).

create unique index idx_menu_unique on menu (pizzeria_id, pizza_name) ;

SET enable_seqscan = off;

explain analyze 
SELECT *
FROM menu
WHERE pizzeria_id = 1 AND pizza_name = 'cheese pizza';
--Index Scan using idx_menu_unique on menu  (cost=0.14..8.16 rows=1 width=35) (actual time=0.128..0.129 rows=1.00 loops=1)

SET enable_seqscan = on;




