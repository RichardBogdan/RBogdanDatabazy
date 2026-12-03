WITH distinct_country AS (
    SELECT DISTINCT country 
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY country) AS country_id,
    country
FROM distinct_country