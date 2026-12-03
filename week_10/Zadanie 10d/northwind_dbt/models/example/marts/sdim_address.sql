WITH distinct_address AS (
    SELECT DISTINCT address 
    FROM {{ ref('stg_customers') }}
    WHERE address IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY address) AS address_id,
    address
FROM distinct_address