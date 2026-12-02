SELECT DISTINCT
    EXTRACT(QUARTER FROM order_date)::INT,
    'Q' || EXTRACT(QUARTER FROM order_date)::INT
FROM {{ref('stg_orders')}}
ORDER BY 1