SELECT  
    ISBN,
    title,
    author,
    release_year,
    publisher
FROM {{ref('stg_books')}}
