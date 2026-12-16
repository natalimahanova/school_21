select distinct
       pizza_name,
       p.name as pizzeria_name
from menu m
join pizzeria p on p.id = m.pizzeria_id
join person_order po on po.menu_id = m.id
join person ps on ps.id = po.person_id
where ps.name in ('Denis', 'Anna')
order by 1,2 ;