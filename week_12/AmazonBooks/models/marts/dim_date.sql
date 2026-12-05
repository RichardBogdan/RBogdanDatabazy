SELECT
    TO_CHAR(rated_date, 'YYYYMMDD')::INT  AS dateId,
    rated_date,
    EXTRACT(YEAR    FROM rated_date)::INT AS year,
    EXTRACT(QUARTER FROM rated_date)::INT AS quarter,
    EXTRACT(MONTH   FROM rated_date)::INT AS month,
    TRIM(TO_CHAR(rated_date, 'Month'))    AS month_name,
    EXTRACT(DAY     FROM rated_date)::INT AS day,
    EXTRACT(ISODOW  FROM rated_date)::INT AS day_of_week,
    TRIM(TO_CHAR(rated_date, 'Day'))      AS day_name
FROM (
    SELECT DISTINCT timestamp::DATE AS rated_date
    FROM {{ ref('stg_ratings') }}
) d