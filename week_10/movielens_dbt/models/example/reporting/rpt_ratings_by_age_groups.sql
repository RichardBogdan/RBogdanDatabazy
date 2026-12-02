SELECT 
    du.age_group,
    du.occupation_name,
    COUNT(r.rating) AS rating_count,
    ROUND(AVG(r.rating),2) AS avarage_rating,
    MAX(r.rating) AS highest_rating,
    MIN(r.rating) AS lowest_rating
FROM {{ref('fact_rating')}} r 
LEFT JOIN {{ref('dim_user')}} du ON r.user_id = du.user_id
GROUP BY du.age_group, du.occupation_name