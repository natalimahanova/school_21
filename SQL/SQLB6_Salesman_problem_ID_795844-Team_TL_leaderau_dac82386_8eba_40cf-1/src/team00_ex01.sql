WITH RECURSIVE search_tour (start_point, current_point, path, total_cost, depth) AS (
    SELECT
        point1                          AS start_point,
        point2                          AS current_point,
        ARRAY[point1, point2]::TEXT[]   AS path,
        cost                            AS total_cost,
        2                               AS depth
    FROM distances
    WHERE point1 = 'a'

    UNION ALL

    SELECT
        st.start_point,
        d.point2,
        st.path || d.point2,
        st.total_cost + d.cost,
        st.depth + 1
    FROM search_tour AS st
    JOIN distances AS d
        ON d.point1 = st.current_point
    WHERE d.point2 <> ALL (st.path)
      AND st.depth < 4
),

full_tours AS (
    SELECT
        st.total_cost + back.cost   AS total_cost,
        st.path || back.point2      AS tour
    FROM search_tour AS st
    JOIN distances AS back
        ON back.point1 = st.current_point
       AND back.point2 = st.start_point
    WHERE st.depth = 4
)

SELECT total_cost, tour
FROM full_tours
WHERE total_cost = (SELECT MIN(total_cost) FROM full_tours)
   OR total_cost = (SELECT MAX(total_cost) FROM full_tours)
ORDER BY total_cost, tour;