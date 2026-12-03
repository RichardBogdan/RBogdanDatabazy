SELECT  
    sdm.month_name,
    sdm.month,
    dd.week,
    dd.year,
    fo.price,
    fo.quantity,
    fo.total_amount
FROM {{ref('fact_order')}} fo
LEFT JOIN {{ref('dim_date')}} dd ON dd.date_id = fo.date_id
LEFT JOIN {{ref('sdim_month')}} sdm ON sdm.month_id = dd.month_id

/*SELECT 
	month_name,
	MAX(total_amount) AS max_amount
FROM dbt.rpt_most_profitable_month
GROUP BY month_name

sql dotaz k grafu

vypise pre vsetky mesiace ich maximalny sumu predaja v ten mesiac
*/