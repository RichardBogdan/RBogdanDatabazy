SELECT
    ROW_NUMBER() OVER(ORDER BY d.order_date) AS date_id,
    d.order_date,
    sd.day_id,
    EXTRACT(WEEK FROM d.order_date)::INT AS week,
    sm.month_id,
    EXTRACT(YEAR FROM d.order_date)::INT AS year,
    sq.quarter_id
FROM (SELECT DISTINCT order_date FROM {{ref('stg_orders')}}) d
JOIN {{ref('sdim_day')}}     sd ON sd.day     = EXTRACT(DAY FROM d.order_date)::INT
                         AND sd.day_of_week = TO_CHAR(d.order_date, 'FMDay')
JOIN {{ref('sdim_month')}}   sm ON sm.month   = EXTRACT(MONTH FROM d.order_date)::INT
JOIN {{ref('sdim_quarter')}} sq ON sq.quarter = EXTRACT(QUARTER FROM d.order_date)::INT
