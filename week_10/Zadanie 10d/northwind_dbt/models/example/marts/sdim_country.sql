SELECT DISTINCT country 
FROM {{ref('stg_customers')}} 
ORDER BY country
