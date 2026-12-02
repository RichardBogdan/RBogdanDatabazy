SELECT DISTINCT
    EXTRACT(DAY FROM order_date)::INT,
    TO_CHAR(order_date, 'FMDay')
FROM {{ref('stg_orders')}}
ORDER BY 1, 2