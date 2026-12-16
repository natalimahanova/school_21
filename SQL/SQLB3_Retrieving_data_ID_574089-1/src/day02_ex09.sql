with t1 as (select distinct p.id
            from person_order po
			join person p on po.person_id = p.id
			join menu m on m.id = po.menu_id
			where m.pizza_name = 'cheese pizza'
			  and p.gender = 'female'
			)
select distinct p.name as name
from person_order po
	join person p on po.person_id = p.id
	join menu m on m.id = po.menu_id
where m.pizza_name = 'pepperoni pizza' 
   and p.id in (select * from t1)
   and p.gender = 'female'
order by 1 asc ;
