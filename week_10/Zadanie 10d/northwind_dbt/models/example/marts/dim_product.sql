SELECT
    p.product_id,
    p.product_name,
    p.unit,
    s.supplier_name,
    p.category_id,
    sa.address_id,
    sc.city_id,
    sco.country_id
FROM {{ref('stg_products')}} p
JOIN {{ref('stg_suppliers')}} s            ON s.supplier_id = p.supplier_id
JOIN {{ref('sdim_supplier_address')}} sa     ON sa.address    = s.address
JOIN {{ref('sdim_supplier_city')}} sc        ON sc.city       = s.city
JOIN {{ref('sdim_supplier_country')}} sco    ON sco.country   = s.country
ORDER BY p.product_id