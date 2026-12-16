WITH last_rate AS (
    SELECT DISTINCT ON (id) id, 
	       name, 
		   rate_to_usd
    FROM currency
    ORDER BY id, 
	         updated DESC
),
volumes AS (
    SELECT user_id, 
	       type, 
		   currency_id, 
		   SUM(money) AS volume
    FROM balance
    GROUP BY user_id, 
	         type, 
			 currency_id
)
SELECT COALESCE(u.name, 'not defined')     AS name,
       COALESCE(u.lastname, 'not defined') AS lastname,
       v.type,
       v.volume,
       COALESCE(c.name, 'not defined')     AS currency_name,
       COALESCE(c.rate_to_usd, 1)          AS last_rate_to_usd,
       v.volume * COALESCE(c.rate_to_usd, 1) AS total_volume_in_usd
FROM volumes v
	LEFT JOIN "user" u    
		ON u.id = v.user_id
	LEFT JOIN last_rate c 
		ON c.id = v.currency_id
ORDER BY name DESC, 
         lastname, 
		 type;