INSERT INTO menu 
select m.*,
       p.*,
	   'sicilian pizza',
	   900 as price
from
(select max(id) + 1 as id
from menu) m 
full join
(select id as pizzeria_id
from pizzeria 
where name = 'Dominos') p
on 1=1 ;

select *
from menu ;

delete from menu 
where id = 19 ;