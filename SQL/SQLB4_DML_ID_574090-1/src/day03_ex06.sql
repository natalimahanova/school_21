select m1.pizza_name,
       p1.name as pizzeria_name_1,
	   p2.name as pizzeria_name_2,
	   m1.price
from menu m1
cross join menu m2
join pizzeria p1 on p1.id = m1.pizzeria_id
join pizzeria p2 on p2.id = m2.pizzeria_id
where m1.pizzeria_id > m2.pizzeria_id
  and m1.pizza_name = m2.pizza_name
  and m1.price = m2.price
order by 1 ;