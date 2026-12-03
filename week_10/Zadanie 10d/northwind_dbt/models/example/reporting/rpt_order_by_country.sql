SELECT 
    dc.customer_id,
    dc.customer_name,
    sdc.country, 
    fo.quantity, 
    fo.price
FROM {{ref('fact_order')}} fo
LEFT JOIN {{ref('dim_customer')}} dc ON dc.customer_id = fo.customer_id
LEFT JOIN {{ref('sdim_country')}} sdc ON sdc.country_id = dc.country_id

/*
SELECT country, ROUND(AVG(quantity),2) AS avarage_quantity FROM dbt.rpt_order_by_country
GROUP BY country
ORDER BY AVG(quantity) DESC
LIMIT 10

sql dotaz k grafu

tento dotaz vypise krajinu a jej priemer kvantity prvych desat zoradennych od najmenšieho po največšie
*/