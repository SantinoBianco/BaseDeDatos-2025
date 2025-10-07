-- Parte I 
-- 1. Crear la base de datos world
CREATE DATABASE IF NOT EXISTS world;
USE world;


-- 4. Tabla Continent
create table if not exists Continent (
	Name varchar(15) not null primary key,
    Area bigint not null,
    PercentTotalMass decimal(4,1) not null,
    MostPopularCity varchar(50)
);

-- 5. Insertar datos en la tabla Continent
INSERT INTO Continent (Name, Area, PercentTotalMass, MostPopularCity) VALUES
('Africa', 30370000, 20.4, 'Cairo, Egypt'),
('Antarctica', 14000000, 9.2, 'McMurdo Station'),
('Asia', 44579000, 29.5, 'Mumbai, India'),
('Europe', 10180000, 6.8, 'Istanbul, Turkey'),
('North America', 24709000, 16.5, 'Ciudad de México, Mexico'),
('Oceania', 8600000, 5.9, 'Sydney, Australia'),
('South America', 17840000, 12.0, 'São Paulo, Brazil');

-- 2. Crear las tablas segun el diagrama
-- Tabla country
CREATE TABLE IF NOT EXISTS country (
    Code varchar(3) NOT NULL,
    Name varchar(52) NOT NULL DEFAULT '',
    Continent varchar(45) NOT NULL DEFAULT '',
    Region varchar (30) NOT NULL DEFAULT '',
    SurfaceArea DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    IndepYear  SMALLINT DEFAULT NULL,
    Population INT NOT NULL DEFAULT 0,
    LifeExpectancy DECIMAL(3,1) DEFAULT NULL,
    GNP DECIMAL(10,2) DEFAULT NULL,
    GNPOld DECIMAL (10,2) DEFAULT NULL,
    LocalName varchar(45) NOT NULL DEFAULT '',
    GovernmentForm varchar(45) NOT NULL DEFAULT '',
    HeadOfState varchar(60) DEFAULT NULL,
    Capital INT DEFAULT NULL,
    Code2 varchar(2) NOT NULL DEFAULT '',
    PRIMARY KEY (Code),
    foreign key (Continent) references Continent(Name)
);

-- Tabla city
CREATE TABLE IF NOT EXISTS city (
    ID INT AUTO_INCREMENT NOT NULL,
    Name CHAR(35) NOT NULL DEFAULT '',
    CountryCode varchar(3) NOT NULL DEFAULT '',
    District varchar(20) NOT NULL DEFAULT '',
    Population INT NOT NULL DEFAULT 0,
    PRIMARY KEY (ID),
    FOREIGN KEY (CountryCode) REFERENCES country(Code)
);

-- Tabla countrylanguage
CREATE TABLE IF NOT EXISTS countrylanguage (
    CountryCode varchar(3) NOT NULL DEFAULT '',
    Language varchar(30) NOT NULL DEFAULT '',
    IsOfficial ENUM('T','F') NOT NULL DEFAULT 'F',
    Percentage DECIMAL(4,1) NOT NULL DEFAULT 0.0,
    PRIMARY KEY (CountryCode, Language),
    FOREIGN KEY (CountryCode) REFERENCES country(Code)
);

-- Parte II
-- 1 Nombres y regiones de cada pais alfab
select Name, Region
from country
order by Name asc;

-- 2 Nombre y poblacion de las 10 ciudades mas pobladas
select Name, Population
from city
order by Population desc
limit 10;

-- 3 Nombre, region, superficie y forma de gobierno de los 10 paises con menor superficie
select Name, Region, SurfaceArea, GovernmentForm
from country
order by SurfaceArea desc
limit 10;

-- 4 Liste todos los países que no tienen independencia 
select Name
from country
where IndepYear is null; 

-- 5 Liste el nombre y el porcentaje de hablantes que tienen todos los idiomas declarados oficiales.
select Language, Percentage
from countrylanguage
where IsOfficial = 'T';