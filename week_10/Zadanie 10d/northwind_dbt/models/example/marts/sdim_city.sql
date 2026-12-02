SELECT DISTINCT city 
FROM {{ref('stg_customers')}}
ORDER BY city
