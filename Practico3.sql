-- Practico III
use world;

-- Parte I

-- 1  Lista el nombre de la ciudad, nombre del país, región y forma de gobierno de las 10 ciudades más pobladas del mundo.
select 
	c.Name as Ciudad,
	co.Name as Pais,
    co.Region,
    co.GovernmentForm
from city c 
join country co on c.CountryCode = co.Code
order by c.Population desc
limit 10;

-- 2 Listar los 10 países con menor población del mundo, junto a sus ciudades capitales 
select Name, Capital
from country
order by Population asc
limit 10;

-- 3 Listar el nombre, continente y todos los lenguajes oficiales de cada país.
select
	c.Name as Pais,
    c.Continent as Continente,
    cl.language as Idioma_Oficial
from country c
join countrylanguage cl on c.Code = cl.CountryCode
where cl.IsOfficial = 'T';

-- 4 Listar el nombre del país y nombre de capital, de los 20 países con mayor superficie del mundo.
select 
	co.Name as Pais,
    c.Name as Capital
from country co
join city c on co.Capital = c.ID
order by SurfaceArea desc
limit 20;

-- 5 Listar las ciudades junto a sus idiomas oficiales (ordenado por la población de la ciudad) y el porcentaje de hablantes del idioma.
select
	c.Name as Ciudad,
    cl.Language as Idioma,
    cl.Percentage
from city c
join country co on c.CountryCode = co.Code
join countrylanguage cl on co.Code = cl.CountryCode 
where cl.IsOfficial = 'T'
order by c.Population desc;

-- 6 Listar los 10 países con mayor población y los 10 países con menor población (que tengan al menos 100 habitantes) en la misma consulta.
(select
	Name as Pais,
    population,
    'Mayor Poblacion' as categoria
from country
order by population desc
limit 10)
union all
(select
	Name as Pais,
    population,
    'Menor Poblacion' as categoria
from country
where population >= 100
order by population asc
limit 10)
order by population desc;

-- 7 Listar aquellos países cuyos lenguajes oficiales son el Inglés y el Francés 
select distinct co.Name as Pais
from country co
where co.Code in (
    select CountryCode 
    from countrylanguage 
    where Language = 'English' and IsOfficial = 'T'
)
and co.Code in (
    select CountryCode 
    from countrylanguage 
    where Language = 'French' and IsOfficial = 'T'
);

-- 8 Listar aquellos países que tengan hablantes del Inglés pero no del Español en su población.
select distinct co.Name as Pais
from country co
where co.Code in (
    select CountryCode 
    from countrylanguage 
    where Language = 'English'
)
and co.Code not in (
    select CountryCode 
    from countrylanguage 
    where Language = 'Spanish'
);


-- Parte II
SELECT city.Name, country.Name
FROM city
INNER JOIN country ON city.CountryCode = country.Code AND country.Name = 'Argentina';

SELECT city.Name, country.Name
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE country.Name = 'Argentina';

-- RESPUESTA: SÍ, devuelven exactamente los mismos valores.
-- RAZÓN: En INNER JOIN, tanto poner la condición en ON como en WHERE 
-- produce el mismo resultado porque:
-- - ON filtra durante el JOIN
-- - WHERE filtra después del JOIN
-- - Como es INNER JOIN, ambos eliminan las filas que no cumplen la condición

-- Consulta C (con LEFT JOIN):
SELECT city.Name, country.Name
FROM city
LEFT JOIN country ON city.CountryCode = country.Code AND country.Name = 'Argentina';

-- Consulta D (con LEFT JOIN):
SELECT city.Name, country.Name
FROM city
LEFT JOIN country ON city.CountryCode = country.Code
WHERE country.Name = 'Argentina';

-- RESPUESTA: NO, con LEFT JOIN SÍ hay diferencia:
-- - Consulta C: Muestra TODAS las ciudades, pero solo une con Argentina donde coincida
-- - Consulta D: Muestra SOLO las ciudades de Argentina (WHERE elimina el resto)


    