select gs.d::date as missing_date
from generate_series('2022-01-01', '2022-01-10', interval '1 day') gs(d)
	left join person_visits pv1 
		on pv1.visit_date = gs.d 
		and pv1.person_id = 1
	left join person_visits pv2 
		on pv2.visit_date = gs.d 
		and pv2.person_id = 2
where pv1.visit_date is null
  and pv2.visit_date is null
order by missing_date;