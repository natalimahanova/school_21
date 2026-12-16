INSERT INTO menu 
select m.*,
       p.*,
	   'sicilian pizza',
	   900 as price
from
(select max(id) + 1 as id
from menu) m 
full join
(select id as pizzeria_id
from pizzeria 
where name = 'Dominos') p
on 1=1 ;

select *
from menu ;

insert into person_order
with t1 as
		   (select max(id) + 1 as id
			from person_order
			 ),
     t2 as (select id as person_id
 			from person
 			where name = 'Denis'
			 ),
	 t3 as (select max(id) as menu_id
	        from menu
			where pizza_name = 'sicilian pizza')
 select t1.id,
        t2.person_id,
		t3.menu_id,
		'2022-02-24'::date as order_date
 from t1
 full join t2 on 1=1
 full join t3 on 1=1 ;

insert into person_order
with t1 as
		   (select max(id) + 1 as id
			from person_order
			 ),
     t2 as (select id as person_id
 			from person
 			where name = 'Irina'
			 ),
	 t3 as (select max(id) as menu_id
	        from menu
			where pizza_name = 'sicilian pizza')
 select t1.id,
        t2.person_id,
		t3.menu_id,
		'2022-02-24'::date as order_date
 from t1
 full join t2 on 1=1
 full join t3 on 1=1 ;

select *
from person_order;

delete from person_order
where id in (21,22);
delete from menu 
where id = 19 ;

