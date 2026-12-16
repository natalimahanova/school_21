select p.name,
       m.pizza_name,
	   m.price,
	   round((m.price::numeric * (100.00 - discount) / 100.00)) as discount_price,
	   pi.name as pizzeria_name
from person_order po
	join menu m 
		on po.menu_id = m.id
	join person p 
		on po.person_id = p.id
	join person_discounts pd 
		on pd.person_id = po.person_id 
		and pd.pizzeria_id = m.pizzeria_id 
	join pizzeria pi
		on pi.id = pd.pizzeria_id 
order by 1, 2 ;