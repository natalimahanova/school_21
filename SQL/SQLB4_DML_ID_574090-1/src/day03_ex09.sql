insert into person_visits
select pv.id + 1 as id,
       p.*,
       pz.*,
	   '2022-02-24'::date as visit_date
from (select id as pizzeria_id
      from pizzeria 
	  where name = 'Dominos') pz
full join 
(select id as person_id
 from person 
 where name in ('Denis')) p
 on 1=1
 full join 
 (select max(id) as id from person_visits) pv
 on 1=1
 union 
 select pv.id + 2 as id,
       p.*,
       pz.*,
	   '2022-02-24'::date as visit_date
from (select id as pizzeria_id
      from pizzeria 
	  where name = 'Dominos') pz
full join 
(select id as person_id
 from person 
 where name in ('Irina')) p
 on 1=1
 full join 
 (select max(id) as id from person_visits) pv
 on 1=1 ;

select *
from person_visits ;

delete from person_visits
where id in (20, 21) ;