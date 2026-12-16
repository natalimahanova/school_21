select order_date as action_date,
       p.name     as person_name
from person_order po
	join person p on po.person_id = p.id
intersect
select visit_date as action_date,
       p.name     as person_name
from person_visits pv
	join person p on pv.person_id = p.id
order by 1 asc, 2 desc ;

