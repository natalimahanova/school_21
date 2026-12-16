with t1 as ( 
select p.id,
       p.name as pizzeria_name,
       ps.gender
from pizzeria p
	join person_visits pv
		on pv.pizzeria_id = p.id
	join person ps
		on ps.id = pv.person_id
)
(select pizzeria_name
from t1
where gender = 'female'
except all
select pizzeria_name
from t1
where gender = 'male'
)
union all
(select pizzeria_name
from t1
where gender = 'male'
except all
select pizzeria_name
from t1
where gender = 'female'
)
order by 1 ;

with t1 as ( 
select p.id,
       p.name as pizzeria_name,
       ps.gender,
	   count(pv.visit_date) as cnt
from pizzeria p
	join person_visits pv
		on pv.pizzeria_id = p.id
	join person ps
		on ps.id = pv.person_id
group by 1,2,3
)
select t2.pizzeria_name
from (select * from t1 where gender = 'male') as t2 
join (select * from t1 where gender = 'female') as t3  using (id)
where t2.cnt <> t3.cnt
order by 1 ;
