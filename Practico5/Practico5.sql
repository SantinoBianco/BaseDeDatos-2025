use sakila;

-- 1. Cree una tabla de directors con las columnas: Nombre, Apellido, Número de Películas
create table if not exists directors (
	director_id int auto_increment primary key,
    Name varchar(45) not null,
    Last_Name varchar(45) not null,
    Num_films int default 0
);

-- 2. Insertar en directors los top 5 actores/actrices con mayor experiencia usando subquery
insert into directors (Name, Last_Name, Num_films)
select
	a.first_name,
    a.last_name,
    count(fa.film_id) as Num_films
from actor a
join film_actor fa on fa.actor_id = a.actor_id
group by a.actor_id, a.first_name, a.last_name
order by Num_films desc
limit 5;

-- 3. Agregar columna premium_customer a la tabla customer
alter table customer
add column premium_custumer enum('T', 'F') not null default 'F';

-- 4. Marcar los 10 clientes con mayor dinero gastado como premium
update customer
set premium_custumer = 'T'
where customer_id in (
	select customer_id
    from (
		select c.customer_id, sum(p.amount) as total_spent
        from customer c
        join payment p on c.customer_id = p.payment_id
        group by c.customer_id
        order by total_spent desc
        limit 10
	) as top_customers
);

-- 5 Listar, ordenados por cantidad de películas (de mayor a menor), los distintos ratings de las películas existentes
select
	rating,
    count(*) as cantidad_peliculas
from film
group by rating
order by cantidad_peliculas desc;

-- 6 ¿Cuáles fueron la primera y última fecha donde hubo pagos?
select
	min(payment_date) as primera_fecha_pago,
    max(payment_date) as ultima_fecha_pago
from payment;
    
-- 7 Calcule, por cada mes, el promedio de pagos
SELECT 
    MONTHNAME(payment_date) as mes,
    MONTH(payment_date) as mes_numero,
    AVG(amount) as promedio_pagos
FROM payment
GROUP BY MONTH(payment_date), MONTHNAME(payment_date)
ORDER BY mes_numero;

-- 8 Listar los 10 distritos que tuvieron mayor cantidad de alquileres (con la cantidad total de alquileres).
select
	a.district,
    count(r.rental_id) as total_alquileres
from rental r
join customer c on r.customer_id = c.customer_id
join address a on c.address_id = a.address_id
group by a.district
order by total_alquileres desc
limit 10;

-- 9 Modifique la table `inventory_id` agregando una columna `stock` que sea un número entero y representa la cantidad de copias de una misma película que tiene determinada tienda.
-- El número por defecto debería ser 5 copias.
alter table inventory
add column stock int not null default 5;

-- 10 Cree un trigger `update_stock` que, cada vez que se agregue un nuevo registro a la tabla rental, 
-- haga un update en la tabla `inventory` restando una copia al stock de la película rentada
delimiter //

create trigger update_stock
	after insert on rental
    for each row
begin
	update inventory
    set stock = stock -1
    where inventory_id = new.inventory_id
    and stock > 0;
end //

delimiter ;

-- 11 Cree una tabla `fines` que tenga dos campos: `rental_id` y `amount`. El primero es una clave foránea a la tabla rental y el segundo es un valor numérico con dos decimales.
create table if not exists fines (
	rental_id int not null,
    amount decimal(5,2) not null,
    foreign key (rental_id) references rental(rental_id)
);

-- 12 Cree un procedimiento `check_date_and_fine` que revise la tabla `rental` y cree un registro en la tabla `fines` por cada `rental` cuya devolución (return_date)
-- haya tardado más de 3 días (comparación con rental_date). El valor de la multa será el número de días de retraso multiplicado por 1.5.
DELIMITER //

CREATE PROCEDURE check_date_and_fine()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_rental_id INT;
    DECLARE v_rental_date DATE;
    DECLARE v_return_date DATE;
    DECLARE dias_retraso INT;
    DECLARE multa_amount DECIMAL(5,2);
    
    -- Cursor para recorrer rentals con retraso
    DECLARE rental_cursor CURSOR FOR 
        SELECT rental_id, rental_date, return_date
        FROM rental 
        WHERE return_date IS NOT NULL 
        AND DATEDIFF(return_date, rental_date) > 3;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN rental_cursor;
    
    read_loop: LOOP
        FETCH rental_cursor INTO v_rental_id, v_rental_date, v_return_date;
        
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        -- Calcular días de retraso
        SET dias_retraso = DATEDIFF(v_return_date, v_rental_date) - 3;
        
        -- Calcular multa (días de retraso * 1.5)
        SET multa_amount = dias_retraso * 1.5;
        
        -- Insertar multa si no existe ya
        INSERT IGNORE INTO fines (rental_id, amount)
        VALUES (v_rental_id, multa_amount);
        
    END LOOP;
    
    CLOSE rental_cursor;
END//

DELIMITER ;

call check_date_and_fine();

-- 13 Crear un rol `employee` que tenga acceso de inserción, eliminación y actualización a la tabla `rental`.
create role if not exists 'employee';
grant insert, delete, update on sakila.rental to 'employee';

-- 14 Revocar el acceso de eliminación a `employee` y crear un rol `administrator` que tenga todos los privilegios sobre la BD `sakila`
revoke delete on sakila.rental from 'employee';
create role if not exists 'administrator';
grant all privileges on sakila.* to 'administrator';

-- 15 Crear dos roles de empleado. A uno asignarle los permisos de `employee` y al otro de `administrator`.
-- Usuario 1 con permisos de employee
create role if not exists 'empleado1';
GRANT 'employee' TO 'empleado1';

create role if not exists 'empleado2';
GRANT 'administrator' TO 'empleado1';

