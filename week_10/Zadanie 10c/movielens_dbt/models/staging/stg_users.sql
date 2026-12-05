SELECT 
        TRIM(id)::INT As user_id, 
        TRIM(age)::INT AS age, 
        UPPER(Trim(gender)) AS gender,
        TRIM(ocupation_id)::INT AS occupation_id, 
        TRIM(zip_code) AS zip_code
    FROM {{ source('bronze', 'users')}}