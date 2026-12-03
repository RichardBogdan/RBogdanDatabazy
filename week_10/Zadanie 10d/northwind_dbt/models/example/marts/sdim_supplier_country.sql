WITH distinct_ctry AS (
    SELECT DISTINCT country 
    FROM {{ref('stg_suppliers')}}
    WHERE country IS NOT NULL
)

SELECT 
    ROW_NUMBER() OVER (ORDER BY country) AS country_id, 
    country 
FROM distinct_ctry
