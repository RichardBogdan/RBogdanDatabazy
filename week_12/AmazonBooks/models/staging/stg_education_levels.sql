SELECT
    TRIM(educationId)::INT AS educationId,
    TRIM(name) AS name 
FROM {{source('bronze','education_levels')}}