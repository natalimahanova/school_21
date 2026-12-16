with t1 as ( 
	select distinct id as menu_id
	from menu
	except
	select distinct menu_id
	from person_order 
	)
select distinct m.pizza_name,
                m.price,
				p.name as pizzeria_name
from menu m
    join t1 
		on m.id = t1.menu_id
	join pizzeria p
		on m.pizzeria_id = p.id
order by 1,2; 
