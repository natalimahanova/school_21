DROP INDEX IF EXISTS idx_1;

SET enable_seqscan = OFF;
SET enable_memoize = OFF;
SET enable_hashjoin = OFF;
SET enable_mergejoin = OFF;

--Execution Time: 0.224 ms
EXPLAIN ANALYZE
SELECT
    m.pizza_name AS pizza_name,
    max(rating) OVER (PARTITION BY rating ORDER BY rating
                      ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS k
FROM menu m
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1, 2;

CREATE INDEX idx_1 ON pizzeria (rating);
--rating — столбец, по которому идёт PARTITION BY и ORDER BY в оконной функции;
--индекс по rating даст данные в нужном порядке → Sort исчезнет;
--pizzeria маленькая, но даже на ней Sort убирается.

VACUUM ANALYZE menu;
VACUUM ANALYZE pizzeria;

--Execution Time: 0.187 ms
EXPLAIN ANALYZE
SELECT
    m.pizza_name AS pizza_name,
    max(rating) OVER (PARTITION BY rating ORDER BY rating
                      ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS k
FROM menu m
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1, 2;

--Index Scan using idx_1 on pizzeria pz стоит внешней стороной Nested Loop;

SET enable_seqscan = ON;
SET enable_memoize = ON;
SET enable_hashjoin = ON;
SET enable_mergejoin = ON;


