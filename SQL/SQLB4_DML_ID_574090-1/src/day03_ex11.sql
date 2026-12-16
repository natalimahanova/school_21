INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (19, 2, 'greek pizza', 800); 

update menu
set price = price*0.9
where id = 19 ;

select *
from menu ;

delete from menu 
where id = 19 ;