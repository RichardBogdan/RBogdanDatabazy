WITH distinct_city AS (
    SELECT DISTINCT city 
    FROM {{ ref('stg_customers') }}
    WHERE city IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY city) AS city_id,
    city
FROM distinct_city