WITH distinct_months AS (
    SELECT DISTINCT 
        EXTRACT(MONTH FROM order_date)::INT AS month,
        TO_CHAR(order_date, 'FMMonth') AS month_name
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY month) AS month_id,
    month,
    month_name
FROM distinct_months