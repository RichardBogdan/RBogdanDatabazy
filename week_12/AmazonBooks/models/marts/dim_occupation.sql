SELECT 
    occupationId,
    name
FROM {{ref('stg_occupations')}}