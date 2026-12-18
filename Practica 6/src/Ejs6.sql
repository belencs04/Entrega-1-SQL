
-- Ejercicio 1/20: Muestra el nombre y la población de los países 
--de Europa (continent = 'Europe'), de mayor a
--menor población.
--Resultado esperado: 46 filas. 
-- Primera fila: Russian Federation | 146934000 

SELECT name, population 
FROM country 
WHERE continent = 'Europe'
ORDER BY population DESC;

-- Ejercicio 2/20: 
-- Lista, sin repetidos, las regiones (region) 
-- de los países de Á frica (continent = 'Africa'),
-- ordenadas alfabéticamente.

-- Resultado esperado: 5 filas. Primera fila: Central Africa.

SELECT DISTINCT(Region) FROM country
WHERE Continent == 'Africa'
ORDER BY Region ASC;

-- Ejercicio 3/20
-- Muestra title, runtime y vote_average 
-- de las películas que duran entre 
-- 90 y 100 minutos (ambos incluidos) y 
-- tienen nota mayor que 8. Ordena por 
-- duración de mayor a menor y, a igual
-- duración, por tí tulo de la A a la Z.
-- Resultado esperado: 5 filas. 
-- Primera fila: Stiff Upper Lips 
-- | 99.0 | 10.0.

SELECT title, runtime, vote_average 
FROM movies
WHERE runtime BETWEEN 90 AND 100
AND vote_average > 8
ORDER BY runtime DESC, title ASC;

-- Ejercicio 4/20
-- Muestra title, original_language y budget 
-- de las películas cuyo idioma original no sea inglés
-- (en), francés (fr) ni español (es) y 
-- cuyo presupuesto supere los 50.000.000. 
-- Ordénalas de mayor a menor presupuesto.
-- Resultado esperado: 6 filas. 
-- Primera fila: The Flowers of War | zh | 94000000.

SELECT title, original_language, budget
FROM movies
WHERE original_language != 'en' 
AND original_language != 'fr'
AND original_language != 'es'
AND budget > 50000000
ORDER BY budget DESC;


-- Ejercicio 5/20
-- Muestra operator, fatalities y location de los accidentes 
-- de operadores cuyo nombre empieza
-- por 'Air' y con al menos 100 fallecidos. 
-- Ordénalos de más a menos fallecidos.
-- Resultado esperado: 12 filas. 
-- Primera fila: Air India | 329 | AtlantiOcean, 
-- 110 miles West of Ireland.

SELECT operator, fatalities, location 
FROM crash 
WHERE LOWER(operator) LIKE('air%')
AND fatalities >= 100
ORDER BY fatalities DESC;

-- Ejercicio 6/20

-- Muestra name y continent de los países de Oceanía 
-- (continent = 'Oceania') que no tienen año
-- de independencia (indepyear), ordenados por nombre.
-- Resultado esperado: 14 filas. 
-- Primera fila: American Samoa | Oceania.

SELECT name, continent FROM country
WHERE continent == 'Oceania' 
AND indepyear IS NULL
ORDER BY name;

-- Ejercicio 7/20
-- Genera una ficha de las películas de las 
-- sagas de El Señor de los Anillos y 
-- El Hobbit (título que empieza por 
-- 'The Lord of the Rings' o por 'The Hobbit'). 
-- Columna ficha: el título en mayúsculas
-- seguido del año entre paréntesis, 
-- por ejemplo THE HOBBIT: AN UNEXPECTED JOURNEY
-- (2012). Añade vote_average y ordena por fecha de estreno.
-- Resultado esperado: 6 filas. 
-- Primera fila: THE LORD OF THE RINGS: 
-- THE FELLOWSHIP OF
-- THE RING (2001) | 8.0.

SELECT CONCAT(UPPER(title), ' (', 
SUBSTR(release_date, 1, 4), ')') AS ficha,
       vote_average
FROM movies
WHERE title LIKE 'The Lord of the Rings%'
   OR title LIKE 'The Hobbit%'
ORDER BY release_date;

-- Ejercicio 8/20
-- Por año del accidente, calcula el número 
-- de accidentes y el total de fallecidos. 
-- Muestra solo los años con al menos 80 
-- accidentes, de más a menos accidentes. 
-- Columnas: anio, accidentes,muertos. 
-- Atención: datecrash es texto con formato 
-- MM/DD/AAAA.
-- Resultado esperado: 17 filas. 
-- Primera fila: 1972 | 104 | 2937.

SELECT SUBSTR(datecrash, 7, 4) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY anio
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;

-- Ejercicio 9/20
-- Para cada país de la tabla city 
-- (countrycode), muestra el número de 
-- ciudades registradas y la
-- población total de esas ciudades. 
-- Solo países con más de 100 ciudades, 
-- ordenados por número
-- de ciudades de mayor a menor.
-- Resultado esperado: 8 filas. 
-- Primera fila: CHN | 363 | 175953614

SELECT countrycode AS pais, COUNT(name) AS
num_cities,
SUM(population) AS habitantes
FROM city
GROUP BY pais
HAVING num_cities > 100
ORDER BY num_cities DESC;

-- Ejercicio 10/20
-- Muestra el nombre de la ciudad, 
-- el nombre de su país y su población para 
-- las ciudades de más
-- de 8.000.000 de habitantes, de mayor a 
-- menor población. Necesitas unir city y 
-- country.
-- Resultado esperado: 10 filas. 
-- Primera fila: Mumbai (Bombay) 
-- | India | 10500000.

SELECT ci.name AS ciudad,
       co.name AS pais,
       ci.population AS poblacion
FROM city AS ci
INNER JOIN country AS co
  ON ci.countrycode = co.code
WHERE ci.population > 8000000
ORDER BY ci.population DESC;

-- Ejercicio 11/10
-- Clasifica las películas por duración 
-- (ignora las que no tienen runtime): 
-- 'Corta' si dura menos de
-- 90 minutos, 'Normal' de 90 a 120 y 
-- 'Larga' si dura más de 120. 
-- Cuenta cuántas películas hay de
-- cada tipo, de más a menos.
-- Resultado esperado: 3 filas. 
-- Primera fila: Normal | 3108.

WITH runtime_class AS (
    SELECT title, runtime,
        CASE
            WHEN runtime > 120 THEN 'Larga'
            WHEN runtime >= 90 THEN 'Normal'
            ELSE 'Corta'
        END AS classification
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT classification, COUNT(*) AS number
FROM runtime_class
GROUP BY classification
ORDER BY number DESC;

-- Ejercicio 12/20

-- En una sola consulta, 
-- obtén el total de accidentes, 
-- cuántos tienen número de vuelo
-- (flight_number) informado y cuántos no. 
-- Columnas: accidentes, con_vuelo, sin_vuelo.
-- Resultado esperado: 1 fila. 
-- Primera fila: 5268 | 1069 | 4199.

SELECT COUNT(*) as accidentes, 
COUNT(flight_number) as con_vuelo,
COUNT(CASE WHEN flight_number IS NULL THEN 1 END)
as sin_vuelo
FROM crash;

-- Ejercicio 13/20
-- Considera solo los idiomas oficiales 
-- (isofficial = 'T') de la tabla 
-- countrylanguage. 
-- Para cada idioma, cuenta en cuántos países 
-- es oficial y muestra solo los que lo son 
-- en al menos 5 países.
-- Ordena por número de países 
-- (de mayor a menor) y, a igualdad, por idioma.
-- Resultado esperado: 6 filas. 
-- Primera fila: English | 44.

SELECT language, 
COUNT(countrycode) AS num_paises
FROM countrylanguage
WHERE isofficial == 'T'
GROUP BY language
HAVING num_paises >= 5
ORDER BY num_paises DESC, language;

-- Ejercicio 14/20
-- Muestra el nombre y la población de los 
-- países cuya población supera la población 
-- media de todos los países, de mayor a menor 
-- población.
-- Resultado esperado: 38 filas. 
-- Primera fila: China | 1277558000

WITH media AS (
    SELECT AVG(population) AS avg_habitantes
    FROM country
)
SELECT c.name, c.population
FROM country AS c, media AS m
WHERE c.population > m.avg_habitantes
ORDER BY c.population DESC;

-- Ejercicio 15/20
-- Para los países de África (continent = 'Africa'), 
-- muestra name, continent, lifeexpectancy y la
-- esperanza de vida media de su continente 
-- redondeada a 1 decimal (esperanza_media). Quédate
-- solo con los países cuya esperanza de vida 
-- supera esa media (ya redondeada), de mayor a menor.
-- Resultado esperado: 22 filas. 
-- Primera fila: Saint Helena | Africa | 76.8 | 52.6.

WITH esperanza_media AS(
    SELECT ROUND(AVG(lifeexpectancy),1) AS esp_media FROM country
    WHERE continent == 'Africa'
)

SELECT c.name, c.continent, c.lifeexpectancy, e.esp_media
FROM country AS c, esperanza_media AS e
WHERE c.lifeexpectancy > e.esp_media
AND continent == 'Africa'
ORDER BY c.lifeexpectancy DESC;

-- Ejercicio 16/20
-- Para los países de Sudamérica 
-- (continent = 'South America'), muestra el nombre, 
-- el número de ciudades registradas en city y 
-- el número de idiomas registrados en countrylanguage. 
-- Incluye solo países con datos en ambas tablas y ordénalos 
-- por número de ciudades de mayor a menor.
-- Resultado esperado: 14 filas. 
-- Primera fila: Brazil | 250 | 5.

WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT co.name, ci.num_ciudades, i.num_idiomas
FROM country AS co
INNER JOIN ciudades AS ci ON ci.countrycode = co.code
INNER JOIN idiomas AS i ON i.countrycode = co.code
WHERE co.continent = 'South America'
ORDER BY ci.num_ciudades DESC;

-- Ejercicio 17/20
-- Clasifica cada accidente en 'Sin datos' (aboard nulo o 0),
-- 'Sin supervivientes' (fatalities igual a aboard) o 
-- 'Con supervivientes' (el resto). 
-- Cuenta los accidentes de cada categoría, de más a menos.
-- Resultado esperado: 3 filas. 
-- Primera fila: Sin supervivientes | 3512

WITH acc_class AS(
    SELECT aboard, fatalities,
    CASE 
        WHEN aboard == 0 or aboard IS NULL THEN 'Sin datos'
        WHEN aboard == fatalities THEN 'Sin supervivientes'
        ELSE 'Con Supervivientes'
    END AS classification
    FROM crash
)

SELECT classification, COUNT(*) AS number_category
FROM acc_class
GROUP BY classification
ORDER BY number_category DESC;

-- Ejercicio 18/20
-- Para los operadores con nombre informado y 
-- al menos 30 accidentes, muestra operator, el
-- número de accidentes y la media de fallecidos 
-- por accidente con 1 decimal (media_muertos).
-- Ordénalos de mayor a menor media.
-- Resultado esperado: 17 filas. 
-- Primera fila: Aeroflot | 179 | 40.0.

SELECT operator, COUNT(*) AS num_accidentes, ROUND(AVG(fatalities),1) 
AS media_fatalities
FROM crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING num_accidentes > 30
ORDER BY media_fatalities DESC;

-- Ejercicio 19/20
-- Muestra los idiomas con al menos 20 películas 
-- cuya nota media (vote_average) supera la nota
-- media de todas las películas. 
-- Columnas: original_language, peliculas y nota 
-- (media con 2 decimales). 
-- Ordénalos de mayor a menor nota.
-- Resultado esperado: 4 filas. Primera fila: es | 32 | 6.66

WITH nota_media AS (
    SELECT ROUND(AVG(vote_average), 2) AS media_nota
    FROM movies
)

SELECT m.original_language, 
COUNT(*) AS number_films, ROUND(AVG(vote_average),2) AS media_idioma
FROM movies AS m, nota_media AS n
GROUP BY m.original_language
HAVING number_films >= 20
AND media_idioma > n.media_nota
ORDER BY media_idioma DESC;

-- Ejercicio 20/20
-- Esta consulta debería mostrar el idioma original y 
-- la nota media de las películas con duración
-- conocida y mayor que 0, solo para idiomas con 
-- nota media superior a 6 y al menos 20 películas,
-- de mayor a menor nota. 
-- Contiene varios errores: encuéntralos, 
-- explica cada uno y corrígela.

-- ERRORES DE LA CONSULTA ORIGINAL

-- Error 1: "title" en el SELECT.
-- Al agrupar por original_language, cada fila del resultado
-- representa un idioma con muchas películas. "title" no está en
-- el GROUP BY ni dentro de una función de agregado, así que no
-- tiene un único valor por grupo: SQLite muestra uno cualquiera
-- y otros motores dan error. Lo he eliminado.

-- Error 2: "WHERE media > 6".
-- Tiene dos problemas. Primero, "media" es un alias definido en
-- el SELECT, que se ejecuta después del WHERE, por lo que en el
-- WHERE todavía no existe. Segundo, AVG es una función de agregado
-- que se calcula por grupo, y el WHERE filtra filas individuales
-- antes de agrupar. Las condiciones sobre agregados van en el
-- HAVING, que filtra los grupos después del GROUP BY.

-- Error 3: "runtime = NULL".
-- Comparar con NULL usando "=" nunca da verdadero, así que el
-- WHERE descartaba todas las filas. Para NULL hay que usar
-- IS NULL / IS NOT NULL. Además la condición estaba al revés:
-- el enunciado pide películas con duración conocida y mayor que 0,
-- por eso uso "runtime IS NOT NULL AND runtime > 0".

-- Error 4: falta la condición de "al menos 20 películas".
-- La consulta original no la comprobaba. Como se cuenta por
-- idioma (por grupo), va en el HAVING con COUNT(*). "Al menos"
-- incluye el 20, así que se usa ">=".


SELECT original_language, AVG(vote_average) AS media_lang
FROM movies
WHERE runtime IS NOT NULL AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media_lang DESC;