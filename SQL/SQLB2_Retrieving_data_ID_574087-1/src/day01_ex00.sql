select id         as object_id,
       pizza_name as object_name
from menu
union all
select id         as object_id,
       name       as object_name
from person
order by 1,2 ;
