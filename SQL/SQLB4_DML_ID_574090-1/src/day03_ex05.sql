select p.name
from pizzeria p
    join person_visits pv
		on pv.pizzeria_id = p.id
	join person ps
		on ps.id = pv.person_id
where ps.name = 'Andrey'
except
select p.name
from pizzeria p
    join menu m
		on p.id = m.pizzeria_id
    join person_order po
		on po.menu_id = m.id
	join person ps
		on ps.id = po.person_id
where ps.name = 'Andrey' 
order by 1;