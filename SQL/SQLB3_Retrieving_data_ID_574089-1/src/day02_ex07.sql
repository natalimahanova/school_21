with tq as (select pv.pizzeria_id,
                   pz.name
            from person_visits pv
			join person p on pv.person_id = p.id
			join pizzeria pz on pz.id = pv.pizzeria_id
			where pv.visit_date = '2022-01-08'
			  and p.name = 'Dmitriy')
select distinct tq.name as pizzeria_name
from menu m 
	join tq 
		on tq.pizzeria_id = m.pizzeria_id
where m.price < 800 ;