{{ config(
    indexes=[
        {'columns': ['employee_id']},
        {'columns': ['date_id']},
        {'columns': ['customer_id']},
        {'columns': ['product_id']},
        {'columns': ['shipper_id']}
    ]
) }}

SELECT
    od.order_detail_id,
    od.order_id,
    od.quantity,
    p.price,
    (od.quantity * p.price) AS total_amount,
    o.employee_id,
    d.date_id,           --zle ma byt date
    o.customer_id,
    od.product_id,
    o.shipper_id
FROM {{ref('stg_order_details')}} od
JOIN {{ref('stg_orders')}}   o ON o.order_id   = od.order_id
JOIN {{ref('stg_products')}} p ON p.product_id = od.product_id
JOIN {{ref('dim_date')}}       d ON d.order_date  = o.order_date        
ORDER BY od.order_detail_id