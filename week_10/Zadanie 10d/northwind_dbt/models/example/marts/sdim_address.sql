SELECT 
    ROW_NUMBER() OVER (ORDER BY address) AS address_id, 
    address
FROM {{ref('stg_customers')}} 
ORDER BY address