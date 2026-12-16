select p.name,
       count(pv.id) as count_of_visits
from person_visits pv
	join person p on pv.person_id = p.id
group by 1
having count(pv.id) > 3 ;