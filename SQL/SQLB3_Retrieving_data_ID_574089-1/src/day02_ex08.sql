select distinct p.name as name
from person_order po
	join person p on po.person_id = p.id
	join menu m on m.id = po.menu_id
where p.address in ('Moscow', 'Samara')
  and m.pizza_name in ('pepperoni pizza', 'mushroom pizza')
  and p.gender = 'male'
order by 1 desc ;