SELECT
    ROW_NUMBER() OVER(ORDER BY userId,ISBN,rating)::INT AS ratingId,
    TRIM(UserID)::INT AS userId,
    TRIM(ISBN) AS ISBN,
    TRIM(rating)::DOUBLE PRECISION AS rating,
    TRIM (datetime)::TIMESTAMP AS timestamp
FROM {{source('bronze','ratings')}}