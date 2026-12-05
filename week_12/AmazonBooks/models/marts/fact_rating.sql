{{ config(
    materialized='table',
    indexes=[
        {'columns': ['userId']},
        {'columns': ['ISBN']},
        {'columns': ['occupationId']},
        {'columns': ['educationId']},
        {'columns': ['dateId']}
    ]
) }}

SELECT
    r.ratingId,
    r.userId,
    r.ISBN,
    u.occupationId,
    u.educationId,
    dd.dateId,
    r.rating
FROM {{ ref('stg_ratings') }} r
LEFT JOIN {{ ref('stg_users') }} u
    ON u.userId = r.userId
LEFT JOIN {{ ref('dim_date') }} dd
    ON dd.rated_date = r.timestamp::DATE