--Partial index (частичный индекс) — это индекс, который строится не по всей таблице, а только по строкам, удовлетворяющим условию WHERE.
--В нашем случае: нельзя, чтобы у одного человека (person_id) в одном меню (menu_id) 1 января 2022 года было два заказа.


CREATE UNIQUE INDEX idx_person_order_order_date
ON person_order (person_id, menu_id)
WHERE order_date = '2022-01-01';

SET enable_seqscan = off;

EXPLAIN ANALYZE
SELECT person_id, menu_id
FROM person_order
WHERE person_id = 1
  AND menu_id = 1
  AND order_date = '2022-01-01';
--Index Only Scan using idx_person_order_order_date on person_order  (cost=0.13..4.15 rows=1 width=16) (actual time=0.122..0.122 rows=1.00 loops=1)

SET enable_seqscan = on;