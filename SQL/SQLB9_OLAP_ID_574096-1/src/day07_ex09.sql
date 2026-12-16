select address,
       round(max(age)::numeric - min(age)::numeric / max(age)::numeric, 2) as formula,
       round(avg(age), 2) as average,
       (max(age)::numeric - min(age)::numeric / max(age)::numeric) > avg(age) as comparison
from person
group by address
order by address;
