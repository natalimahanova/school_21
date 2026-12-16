INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (19, 2, 'greek pizza', 800); 

insert into menu (id, pizzeria_id, pizza_name, price)
select (select max(id)+1 from menu),
       (select id from pizzeria where name = 'Dominos'),
       'greek pizza', 800;

select *
from menu ;

insert into person_order
with t1 as (select id as menu_id
	        from menu
			where pizza_name = 'greek pizza'
)
select (select max(id) from person_order) + g.n as id,
       p.id as person_id,
	   t1.menu_id,
	   '2022-02-25'::date as order_date
from person p
cross join lateral generate_series(1, (select count(id) from person)) as g(n)
join t1 on 1=1
where p.id = (select min(id) from person) + g.n - 1 ;

select *
from person_order ;
