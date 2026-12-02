SELECT DISTINCT city 
FROM {{ref('stg_suppliers')}} 
ORDER BY city
