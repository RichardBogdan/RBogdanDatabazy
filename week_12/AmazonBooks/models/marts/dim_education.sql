SELECT 
    educationId,
    name
FROM {{ref('stg_education_levels')}}