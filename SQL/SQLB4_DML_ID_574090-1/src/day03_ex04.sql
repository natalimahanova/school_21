with t1 as ( 
select p.id,
       p.name
from pizzeria p
    join menu m
		on p.id = m.pizzeria_id
	join person_order po
		on po.menu_id = m.id
	join person ps
		on ps.id = po.person_id
where ps.gender = 'male'
),
t2 as ( 
select p.id,
       p.name
from pizzeria p
    join menu m
		on p.id = m.pizzeria_id
	join person_order po
		on po.menu_id = m.id
	join person ps
		on ps.id = po.person_id
where ps.gender = 'female'
)
(select t1.name as pizzeria_name
from t1 
except
select t2.name as pizzeria_name
from t2)
union 
(select t2.name as pizzeria_name
from t2 
except
select t1.name as pizzeria_name
from t1)
order by 1 ;