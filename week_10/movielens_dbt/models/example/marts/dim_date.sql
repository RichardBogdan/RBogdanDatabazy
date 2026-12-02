SELECT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id, 
    rated_at,
    EXTRACT(DAY     FROM rated_at)::INT        AS day,
    EXTRACT(MONTH   FROM rated_at)::INT        AS month,
    EXTRACT(YEAR    FROM rated_at)::INT        AS year,
    EXTRACT(ISODOW  FROM rated_at)::INT        AS day_of_week,
    TRIM(TO_CHAR(rated_at, 'Day'))             AS day_name,
    EXTRACT(WEEK    FROM rated_at)::INT        AS week,
    TRIM(TO_CHAR(rated_at, 'Month'))           AS month_name,
    EXTRACT(QUARTER FROM rated_at)::INT        AS quarter
FROM (
    SELECT DISTINCT rated_at::DATE AS rated_at
    FROM {{ ref('stg_ratings') }}
) d