WITH unique_categories AS (
    SELECT DISTINCT category_name 
    FROM {{ ref('stg_categories') }}
    WHERE category_name IS NOT NULL
)

SELECT 
    ROW_NUMBER() OVER (ORDER BY category_name) AS category_id, 
    category_name
FROM unique_categories