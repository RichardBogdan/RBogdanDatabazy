SELECT 
    TRIM(ISBN) AS ISBN,
    TRIM(Title) AS title,
    TRIM(Author) AS author,
    TRIM(Year) AS release_year,
    TRIM(Publisher) AS publisher
FROM {{source('bronze','books')}}