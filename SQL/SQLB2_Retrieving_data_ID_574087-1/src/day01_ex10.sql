select p.name as person_name,
       m.pizza_name,
	   pi.name as pizzeria_name
from person_order po
	join person p on po.person_id = p.id
	join menu m on m.id = po.menu_id
	join pizzeria pi on m.pizzeria_id = pi.id
order by 1,2,3;