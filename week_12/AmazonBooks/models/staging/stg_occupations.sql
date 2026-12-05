SELECT
    TRIM(occupationId)::INT AS occupationId,
    TRIM(name) AS name
FROM {{source('bronze','occupations')}}