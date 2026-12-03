WITH distinct_days AS (
    SELECT DISTINCT 
        EXTRACT(DAY FROM order_date)::INT AS day_number,
        TO_CHAR(order_date, 'FMDay') AS day_name
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY day_number) AS day_id,
    day_number AS day,
    day_name AS day_of_week
FROM distinct_days