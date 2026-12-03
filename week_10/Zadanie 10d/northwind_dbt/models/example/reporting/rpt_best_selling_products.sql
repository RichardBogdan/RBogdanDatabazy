SELECT 
    dp.product_id,
    dp.product_name,
    dp.unit,
    dp.supplier_name,
    sdc.category_name,
    fo.quantity,
    fo.price,
    fo.total_amount
FROM {{ref('fact_order')}} fo
LEFT JOIN {{ref('dim_product')}} dp ON dp.product_id = fo.product_id
LEFT JOIN {{ref('sdim_category')}} sdc ON sdc.category_id = dp.category_id

/*
SELECT product_id, SUM(total_amount) 
FROM dbt.rpt_best_selling_products
GROUP BY product_id

sql dotaz ku grafu

tento dotaz vypise idečka produktov a ich celkovu sumu
*/