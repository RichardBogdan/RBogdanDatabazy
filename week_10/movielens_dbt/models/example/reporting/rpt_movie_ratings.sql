SELECT 
    dm.title AS movie_title,
    dm.genre_name,
    COUNT(r.rating) AS rating_count,
    ROUND(AVG(r.rating),2) AS avarage_rating,
    MAX(r.rating) AS highest_rating,
    MIN(r.rating) AS lowest_rating
FROM {{ref('fact_rating')}} r
LEFT JOIN {{ref('dim_movie')}} dm ON dm.movie_id = r.movie_id
GROUP BY dm.title, dm.genre_name