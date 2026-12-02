SELECT
    ROW_NUMBER() OVER (ORDER BY rated_time)::INT AS time_id,
    rated_time,
    EXTRACT(HOUR   FROM rated_time)::INT         AS hour,
    EXTRACT(MINUTE FROM rated_time)::INT         AS minute,
    EXTRACT(SECOND FROM rated_time)::INT         AS second,
    CASE
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 6 AND 11  THEN 'morning'
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM rated_time) BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END                                          AS part_of_day
FROM (
    SELECT DISTINCT rated_at::TIME AS rated_time
    FROM {{ ref('stg_ratings') }}
) t