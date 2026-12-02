SELECT
    employeeid                      AS employee_id,
    TRIM(lastname)                  AS last_name,
    TRIM(firstname)                 AS first_name,
    birthdate                       AS birth_date,
    NULLIF(TRIM(photo), '')         AS photo,
    NULLIF(TRIM(notes), '')         AS notes
FROM {{source('bronze','employees')}}