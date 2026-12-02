{{ config(
    indexes=[
        {'columns': ['customer_id']},
        {'columns': ['address_id']},
        {'columns': ['city_id']},
        {'columns': ['country_id']}
    ]
) }}
SELECT
    c.customer_id,
    c.customer_name,
    a.address_id,
    ci.city_id,
    co.country_id
FROM {{ref('stg_customers')}} c
JOIN {{ref('sdim_address')}} a  ON a.address  = c.address
JOIN {{ref('sdim_city')}}    ci ON ci.city    = c.city
JOIN {{ref('sdim_country')}} co ON co.country = c.country
ORDER BY c.customer_id