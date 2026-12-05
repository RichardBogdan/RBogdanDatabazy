SELECT 
    userId,
    fName,
    lName,
    age,
    gender
FROM {{ref('stg_users')}}
