WITH dist_city AS (
    SELECT DISTINCT city
    FROM {{ref('stg_suppliers')}}
    WHERE city IS NOT NULL
)


SELECT 
    ROW_NUMBER() OVER(ORDER BY city) AS city_id,
    city
FROM dist_city 
ORDER BY city
