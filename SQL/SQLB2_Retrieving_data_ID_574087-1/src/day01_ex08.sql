select order_date,
       p.name || ' (age:' || p.age || ')' as person_information
from person_order po
	natural join (select id as person_id, 
	                     name, 
						 age from person) p 
order by 1,2 ;