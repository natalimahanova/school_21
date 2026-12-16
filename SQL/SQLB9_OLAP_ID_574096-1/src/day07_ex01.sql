select p.name,
       count(*) as count_of_visits
from person_visits pv
	join person p on pv.person_id = p.id
group by person_id, p.name
order by 2 desc, 1 asc 
limit 4 ;