with t1 as (select pv.visit_date
           from person_visits pv
           where pv.visit_date between '2022-01-01'
					           and '2022-01-10'
           and pv.person_id = 1 ),
     t2 as (select pv.visit_date
           from person_visits pv
           where pv.visit_date between '2022-01-01'
					           and '2022-01-10'
           and pv.person_id = 2)
select distinct gs.d::date as missing_date
from generate_series('2022-01-01', '2022-01-10', interval '1 day') gs(d)
	left join t1 
		on gs.d = t1.visit_date
	left join t2 
		on gs.d = t2.visit_date
where t1.visit_date is null
  and t2.visit_date is null
order by missing_date asc;