SELECT  
    TRIM(UserID)::INT AS userId,
    TRIM(fName) AS fName,
    TRIM(lName) AS lName,
    TRIM(age)::INT AS age,
    TRIM(gender) AS gender,
    TRIM(occupationId)::INT AS occupationId,
    TRIM(educationId)::INT AS educationId
FROM {{source('bronze','users')}}