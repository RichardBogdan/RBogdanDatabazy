WITH distinct_quarters AS (
    SELECT DISTINCT 
        EXTRACT(QUARTER FROM order_date)::INT AS quarter,
        'Q' || EXTRACT(QUARTER FROM order_date)::INT AS quarter_name
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER(ORDER BY quarter) AS quarter_id,
    quarter,
    quarter_name
FROM distinct_quarters
