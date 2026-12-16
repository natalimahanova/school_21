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
),
ranked as (
    select name,
           count,
           action_type,
           row_number() over (partition by action_type order by count desc, name asc) as rn
    from combined
)
select name, count, action_type
from ranked
where rn <= 3
order by action_type asc, count desc;