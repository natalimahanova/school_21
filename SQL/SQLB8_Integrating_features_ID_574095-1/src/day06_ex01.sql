truncate table person_discounts ;

insert into person_discounts
with t1 as
(select po.person_id,
	    m.pizzeria_id,
	    count(po.id) as orders
from person_order po
	join menu m on po.menu_id = m.id
group by 1,2)
select ROW_NUMBER() OVER () AS id,
       person_id,
	   pizzeria_id,
	   case when orders = 1 then 10.50 
	        when orders = 2 then 22.00
			else 30.00
	   end as discount
from t1 ;

select *
from person_discounts ;