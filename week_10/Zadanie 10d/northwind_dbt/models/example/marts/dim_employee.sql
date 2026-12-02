SELECT employee_id, last_name, first_name
FROM {{ref('stg_employees')}}
ORDER BY employee_id