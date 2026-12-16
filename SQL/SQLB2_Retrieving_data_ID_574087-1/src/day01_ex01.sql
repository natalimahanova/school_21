SELECT object_name
FROM (
	select 1 as n,
	       pizza_name as object_name
	from menu
	union all
	select 0 as n,
	       name as object_name
	from person
	) AS t1
order by n, object_name ;