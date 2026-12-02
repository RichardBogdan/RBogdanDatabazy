SELECT DISTINCT
    EXTRACT(MONTH FROM order_date)::INT,
    TO_CHAR(order_date, 'FMMonth')
FROM {{ref('stg_orders')}}
ORDER BY 1