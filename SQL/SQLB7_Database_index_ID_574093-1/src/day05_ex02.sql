create index idx_person_name on person (upper(name)) ;
--Функция должна быть IMMUTABLE
--Запрос должен точно совпадать с выражением индекса.

SET enable_seqscan = off;

explain analyze
select *
from person 
where upper(name) = 'ANNA';

--Index Scan using idx_person_name on person  (cost=0.14..8.15 rows=1 width=108) (actual time=1.869..1.874 rows=1.00 loops=1)

SET enable_seqscan = on;

