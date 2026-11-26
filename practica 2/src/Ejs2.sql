SELECT * FROM movies LIMIT 10;

SELECT title, revenue, budget FROM movies
WHERE revenue < budget;

SELECT title, release_date FROM movies 
WHERE LOWER(title) LIKE '%terminator%' ; 

SELECT title, runtime, vote_average FROM movies
WHERE runtime > 120;

SELECT title, status, budget FROM movies
WHERE LOWER(status) LIKE('%released%');

SELECT title, vote_average, overview FROM movies
WHERE vote_average > 7 AND LOWER(overview) LIKE '%god%';

SELECT title, vote_count, vote_average, release_date
FROM movies WHERE vote_count > 1000 AND vote_average < 5;

SELECT title, popularity, release_date, vote_average
FROM movies
WHERE popularity > 100 AND LOWER(overview) LIKE '%alien%';

SELECT title, vote_average, release_date 
FROM movies WHERE
release_date < '1980-01-01';

SELECT title, LENGTH(Tagline), popularity, Tagline
FROM movies
WHERE LENGTH(Tagline) > 100;

SELECT title, release_date, 
runtime, vote_average
FROM movies
WHERE runtime <= 60 AND runtime > 0;