-- Practico IV
use world;

-- Parte I 
-- 1 Listar el nombre de la ciudad y el nombre del país de todas las ciudades que pertenezcan a países con una población menor a 10000 habitantes.
select
	c.Name as Ciudad,
    co.Name as Pais
from city c 
join country co on co.Code = c.CountryCode
where co.Population < 10000;

-- 2 Listar todas aquellas ciudades cuya población sea mayor que la población promedio entre todas las ciudades.
select Name as Ciudad
from city
where Population > (select avg(Population) from city);

-- 3 Listar todas aquellas ciudades no asiáticas cuya población sea igual o mayor a la población total de algún país de Asia.
select 
	c.Name as Ciudad
from city c
join country co on co.Code = c.CountryCode
where co.Continent != 'Asia'
and c.Population >= any(
	select Population
    from country
    where Continent ='Asia'
);

-- 4 Listar aquellos países junto a sus idiomas no oficiales, que superen en porcentaje de hablantes a cada uno de los idiomas oficiales del país.
select
	co.Name as pais,
    cl.Language as Idioma_no_oficial
from country co
join countrylanguage cl on co.Code = cl.CountryCode
where cl.IsOfficial = 'F' 
and cl.Percentage > all(
	select cl.Percentage
    from countrylanguage cl
    where cl.CountryCode = co.Code
    and cl.IsOfficial = 'T'
);

-- 5 Listar (sin duplicados) aquellas regiones que tengan países con una superficie menor a 1000 km2 y exista (en el país) al menos una ciudad con más de 100000 habitantes. 
-- Con subquery:
select distinct Region 
from country
where SurfaceArea < 1000
and  Code in(
	select CountryCode
    from city
    where Population > 100000
);

-- Sin subquery:
select distinct co.Region
from country co
join city c on co.Code = c.CountryCode
where co.SurfaceArea < 1000
and c.Population > 100000;

-- 6 Listar el nombre de cada país con la cantidad de habitantes de su ciudad más poblada.
-- Usando agrupacion
select
	co.Name as Pais,
    max(c.Population) as Ciudad_Mas_Poblada
from country co
join city c on co.Code = c.CountryCode
group by co.Code, co.Name;

-- Usando consultas escalares
select
	co.Name as pais,
    (select max(c.Population)
	 from city c 
     where c.CountryCode = co.Code) as Ciudad_Mas_Poblada
from country co
where exists (select 1 from city c where c.CountryCode = co.Code);

-- 7 Listar aquellos países y sus lenguajes no oficiales cuyo porcentaje de hablantes sea mayor al promedio de hablantes de los lenguajes oficiales.
SELECT 
    co.Name AS Pais,
    cl.Language AS Idioma_No_Oficial
FROM country co
JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE cl.IsOfficial = 'F'
AND cl.Percentage > (
    SELECT AVG(cl2.Percentage)
    FROM countrylanguage cl2
    WHERE cl2.IsOfficial = 'T'
);

-- 8 Listar la cantidad de habitantes por continente ordenado en forma descendente.
SELECT 
    Continent,
    SUM(Population) AS Total_Habitantes
FROM country
GROUP BY Continent
ORDER BY Total_Habitantes DESC;

-- Practico IV
use world;

-- Parte I 
-- 1 Listar el nombre de la ciudad y el nombre del país de todas las ciudades que pertenezcan a países con una población menor a 10000 habitantes.
select
	c.Name as Ciudad,
    co.Name as Pais
from city c 
join country co on co.Code = c.CountryCode
where co.Population < 10000;

-- 2 Listar todas aquellas ciudades cuya población sea mayor que la población promedio entre todas las ciudades.
select Name as Ciudad
from city
where Population > (select avg(Population) from city);

-- 3 Listar todas aquellas ciudades no asiáticas cuya población sea igual o mayor a la población total de algún país de Asia.
select 
	c.Name as Ciudad
from city c
join country co on co.Code = c.CountryCode
where co.Continent != 'Asia'
and c.Population >= any(
	select Population
    from country
    where Continent ='Asia'
);

-- 4 Listar aquellos países junto a sus idiomas no oficiales, que superen en porcentaje de hablantes a cada uno de los idiomas oficiales del país.
select
	co.Name as pais,
    cl.Language as Idioma_no_oficial
from country co
join countrylanguage cl on co.Code = cl.CountryCode
where cl.IsOfficial = 'F' 
and cl.Percentage > all(
	select cl.Percentage
    from countrylanguage cl
    where cl.CountryCode = co.Code
    and cl.IsOfficial = 'T'
);

-- 5 Listar (sin duplicados) aquellas regiones que tengan países con una superficie menor a 1000 km2 y exista (en el país) al menos una ciudad con más de 100000 habitantes. 
-- Con subquery:
select distinct Region 
from country
where SurfaceArea < 1000
and  Code in(
	select CountryCode
    from city
    where Population > 100000
);

-- Sin subquery:
select distinct co.Region
from country co
join city c on co.Code = c.CountryCode
where co.SurfaceArea < 1000
and c.Population > 100000;

-- 6 Listar el nombre de cada país con la cantidad de habitantes de su ciudad más poblada.
-- Usando agrupacion
select
	co.Name as Pais,
    max(c.Population) as Ciudad_Mas_Poblada
from country co
join city c on co.Code = c.CountryCode
group by co.Code, co.Name;

-- Usando consultas escalares
select
	co.Name as pais,
    (select max(c.Population)
	 from city c 
     where c.CountryCode = co.Code) as Ciudad_Mas_Poblada
from country co
where exists (select 1 from city c where c.CountryCode = co.Code);

-- 7 Listar aquellos países y sus lenguajes no oficiales cuyo porcentaje de hablantes sea mayor al promedio de hablantes de los lenguajes oficiales.
SELECT 
    co.Name AS Pais,
    cl.Language AS Idioma_No_Oficial
FROM country co
JOIN countrylanguage cl ON co.Code = cl.CountryCode
WHERE cl.IsOfficial = 'F'
AND cl.Percentage > (
    SELECT AVG(cl2.Percentage)
    FROM countrylanguage cl2
    WHERE cl2.IsOfficial = 'T'
);

-- 8 Listar la cantidad de habitantes por continente ordenado en forma descendente.
SELECT 
    Continent,
    SUM(Population) AS Total_Habitantes
FROM country
GROUP BY Continent
ORDER BY Total_Habitantes DESC;

-- 9 Listar el promedio de esperanza de vida (LifeExpectancy) por continente con una esperanza de vida entre 40 y 70 años.
select
	Continent,
    avg(LifeExpectancy) as Esperanza_de_Vida
from country
where LifeExpectancy >= 40
and LifeExpectancy <= 70 -- Se puede hacer between 40 and 70
group by Continent;
    
-- 10 Listar la cantidad máxima, mínima, promedio y suma de habitantes por continente.
select
	Continent,
    max(Population) as Maximo,
    min(Population) as Minimo,
    avg(Population) as Promedio,
    sum(Population) as Suma
from country
group by continent;


-- Parte II
-- Pregunta: Si en la consulta 6 se quisiera devolver, además de las columnas ya solicitadas, 
-- el nombre de la ciudad más poblada. ¿Podría lograrse con agrupaciones? ¿y con una subquery escalar?

-- RESPUESTA CON SUBQUERY ESCALAR: SÍ es posible
SELECT 
    co.Name AS Pais,
    (SELECT MAX(c.Population) 
     FROM city c 
     WHERE c.CountryCode = co.Code) AS Poblacion_Ciudad_Mas_Poblada,
    (SELECT c.Name 
     FROM city c 
     WHERE c.CountryCode = co.Code 
     ORDER BY c.Population DESC 
     LIMIT 1) AS Nombre_Ciudad_Mas_Poblada
FROM country co
WHERE EXISTS (SELECT 1 FROM city c WHERE c.CountryCode = co.Code);

-- RESPUESTA CON AGRUPACIONES: NO es directo
-- Con GROUP BY no podemos obtener directamente el nombre de la ciudad más poblada
-- porque necesitaríamos agrupar por ciudad también, lo que cambiaría el resultado.

-- CONCLUSIÓN:
-- - Subquery escalar: SÍ, es la forma más directa y clara
-- - Agrupaciones puras: NO, requiere técnicas adicionales como subqueries o window functions
-- - La limitación de GROUP BY es que no puede seleccionar campos no agregados 
--   sin incluirlos en el GROUP BY, lo que cambiaría la naturaleza del resultado