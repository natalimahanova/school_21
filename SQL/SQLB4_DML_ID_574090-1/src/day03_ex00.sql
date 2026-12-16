select distinct
       pizza_name,
       price,
	   p.name as pizzeria_name,
	   pv.visit_date
from menu m
	join pizzeria p
		on m.pizzeria_id = p.id
    join person_visits pv
		on p.id = pv.pizzeria_id
	join person ps 
		on pv.person_id = ps.id
where ps.name = 'Kate'
  and m.price between 800 and 1000
order by 1,2,3;