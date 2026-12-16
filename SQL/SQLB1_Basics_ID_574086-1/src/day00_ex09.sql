select (select name 
        from person p
		where p.id = pv.person_id) as person_name,
		(select name 
        from pizzeria pz
		where pz.id = pv.pizzeria_id) as pizzeria_name
from (select person_id,
             pizzeria_id
      from person_visits 
	  where visit_date between '2022-01-07' and '2022-01-09') pv
order by 1 asc, 2 desc ;
