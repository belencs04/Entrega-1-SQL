SELECT * FROM movies LIMIT 10;

SELECT id, title, popularity, release_date, 
production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%united states%'
ORDER BY popularity DESC;

SELECT vote_count, id, title, popularity, 
vote_average, production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%united states%'
AND vote_average <= 5
ORDER BY vote_count DESC;

SELECT release_date FROM movies LIMIT 5;

SELECT id, title, release_date, vote_average, popularity, production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%japan%'
OR LOWER(production_countries) LIKE '%china%'           
OR LOWER(production_countries) LIKE '%india%'
OR LOWER(production_countries) LIKE '%korea%'
ORDER BY production_countries ASC, release_date ASC;


SELECT production_countries, original_language,
title, 
CASE 
    WHEN original_title IS NULL AND title IS NULL THEN 'Sin titulo'
    WHEN original_title IS NULL THEN title
    WHEN original_title IS NOT NULL THEN original_title
END AS NombreFinal FROM movies
ORDER BY production_countries ASC;


SELECT title, production_countries, 
original_title, homepage, vote_average
FROM movies 
WHERE LOWER(production_countries) LIKE '%spain%'
OR LOWER(production_companies) LIKE '%espa%';