with combined as (
    select p.name,
           count(pv.id) as count,
           'visit' as action_type
    from person_visits pv
        join pizzeria p on pv.pizzeria_id = p.id
    group by 1
    union all
    select p.name,
           count(po.id) as count,
           'order' as action_type
    from person_order po
        join menu m on po.menu_id = m.id
        join pizzeria p on m.pizzeria_id = p.id
    group by 1
)
select name, 
       sum(count) as total_count
from combined
group by name
order by 2 desc, 1 asc;