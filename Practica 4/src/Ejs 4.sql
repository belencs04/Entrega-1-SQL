
SELECT * FROM movies LIMIT 10;

SELECT title, budget, revenue, release_date, 
vote_average
FROM movies
ORDER BY budget DESC 
LIMIT 1;


SELECT calificacion, COUNT(*) AS num_pelis
FROM (SELECT vote_average, 
CASE
    WHEN vote_average < 5 THEN 'mala'
    WHEN vote_average < 7 THEN 'regular'
ELSE 'buena'
END AS calificacion FROM movies) AS t
GROUP BY calificacion
ORDER BY num_pelis DESC;


WITH vote_language AS (
    SELECT 
    original_language, 
    AVG(vote_average) AS vote_avg_lang
    FROM movies
    GROUP BY original_language
)

SELECT movies.title, 
movies.original_language, 
movies.vote_average, 
vote_language.vote_avg_lang

FROM movies JOIN vote_language 
ON movies.original_language =
vote_language.original_language
WHERE movies.vote_average > vote_language.vote_avg_lang
ORDER BY movies.vote_average DESC;

