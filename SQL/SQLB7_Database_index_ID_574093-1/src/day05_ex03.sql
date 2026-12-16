--Обычный индекс хранит только те столбцы, по которым он построен, и ссылку на строку в таблице.
--При Index Scan PostgreSQL идёт в индекс, находит ссылку, потом идёт в таблицу за остальными столбцами (SELECT-список).
--Index Only Scan — это когда все нужные запросу столбцы уже есть в самом индексе, и в таблицу идти не нужно. Это быстрее.

create index idx_person_order_multi on person_order (person_id, menu_id, order_date) ;

VACUUM ANALYZE person_order; --  Heap Fetches: 0

SET enable_seqscan = off;

explain analyze
SELECT person_id, menu_id,order_date
FROM person_order
WHERE person_id = 8 AND menu_id = 14;
--Index Only Scan using idx_person_order_multi on person_order  (cost=0.14..8.16 rows=1 width=20) (actual time=2.747..2.757 rows=1.00 loops=1)

SET enable_seqscan = on;