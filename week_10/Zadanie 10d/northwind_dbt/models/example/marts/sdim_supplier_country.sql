SELECT DISTINCT country 
FROM {{ref('stg_suppliers')}}
ORDER BY country
