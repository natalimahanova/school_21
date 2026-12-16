select p.*
from pizzeria p
where id not in (select distinct pizzeria_id 
                 from person_visits) ;
				
select p.*
from pizzeria p
where not exists (select 1 
                  from person_visits pv
				  where pv.pizzeria_id = p.id) ;