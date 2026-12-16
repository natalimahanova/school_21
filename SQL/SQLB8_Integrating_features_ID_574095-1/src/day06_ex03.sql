drop index if exists idx_person_discounts_unique ;

create unique index idx_person_discounts_unique on person_discounts(person_id, pizzeria_id) ;

set enable_seqscan = OFF ;

explain analyze
select person_id, pizzeria_id
from person_discounts ;
--Index Only Scan using idx_person_discounts_unique on person_discounts  (cost=0.14..12.36 rows=15 width=16) (actual time=0.184..0.190 rows=15.00 loops=1)

set enable_seqscan = ON ;