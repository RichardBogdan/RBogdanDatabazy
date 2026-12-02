SELECT DISTINCT address 
FROM {{ref('stg_suppliers')}} 
ORDER BY address
