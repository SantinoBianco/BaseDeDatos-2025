-- Practivo VI
use classicmodels;

-- 1 Devuelva la oficina con mayor número de empleados.
select o.city, o.country, count(e.employeeNumber) as total_empleado
from offices o
join employees e on o.officeCode = e.officeCode
group by o.officeCode, o.city, o.country
order by total_empleado desc
limit 1;

-- 2 ¿Cuál es el promedio de órdenes hechas por oficina?, ¿Qué oficina vendió la mayor cantidad de productos?
-- Promedio de ordenes por oficina
select avg(ordenes_por_officina) as promedio_ordenes
from (
	select o.officeCode, count(ord.orderNumber) as ordenes_por_officina
    from offices o
    join employees e on o.officeCode = e.officeCode
	join customers c on e.employeeNumber = c.salesRepEmployeeNumber
	join orders ord on c.customerNumber = ord.customerNumber
    group by o.officeCode
) as subquery;

-- officina que vendio mas cantidad
select o.city, o.country, sum(od.quantityOrdered) as total_ordenes
from offices o
join employees e on o.officeCode = e.officeCode
join customers c on e.employeeNumber = c.salesRepEmployeeNumber
join orders ord on c.customerNumber = ord.customerNumber
join orderdetails od on ord.orderNumber = od.orderNumber
group by o.officeCode, o.city, o.country
order by total_ordenes desc
limit 1;

-- 3 Devolver el valor promedio, máximo y mínimo de pagos que se hacen por mes.
select
    month(paymentDate) as mes,
    avg(amount) as promedio_pagos,
    max(amount) as maximo_pago,
    min(amount) as minimo_pago
from payments
group by month(paymentDate)
order by mes;

-- 4 Crear un procedimiento "Update Credit" en donde se modifique el límite de crédito de un cliente con un valor pasado por parámetro.
delimiter //
create procedure UpdateCredit(
	in cliente_numero int,
    in nuevo_limite decimal(10,2)
)
begin
	update customers
    set creditLimit = nuevo_limite
    where customerNumber = cliente_numero;
end
delimiter ;

-- 5 Cree una vista "Premium Customers" que devuelva el top 10 de clientes que más dinero han gastado en la plataforma. 
-- La vista deberá devolver el nombre del cliente, la ciudad y el total gastado por ese cliente en la plataforma.
create view PremiumCustomers as
select 
	c.customerName,
    c.city,
    sum(p.amount) as total_gastado
from customers c
join payments p on c.customerNumber = p.customerNumber
group by c.customerNumber, c.customerName, c.city
order by total_gastado desc
limit 10;

--  6 Cree una función "employee of the month" que tome un mes y un año y 
-- devuelve el empleado (nombre y apellido) cuyos clientes hayan efectuado la mayor cantidad de órdenes en ese mes.
delimiter //
create function employee_of_the_month(mes int, ano int)
returns varchar(100)
reads sql data
deterministic
begin
	declare resultado varchar(100);
    
    select concat(e.firstName, ' ', e.lastName)
    into resultado
    from employees e
    join customers c on e.employeeNumber = c.salesRepEmployeeNumber
    join orders o on c.customerNumber = o.customerNumber
    where month(o.orderDate) = mes and year(o.orderDate) = ano
    group by e.employeeNumber, e.firstName, e.lastName
    order by count(o.orderNumber) desc
    limit 1;
    
    return resultado;
end //
delimiter ;

-- 7 Crear una nueva tabla "Product Refillment". Deberá tener una relación varios a uno con "products" y los campos: `refillmentID`, `productCode`, `orderDate`, `quantity`.
CREATE TABLE ProductRefillment (
    refillmentID INT AUTO_INCREMENT PRIMARY KEY,
    productCode VARCHAR(15) NOT NULL,
    orderDate DATE NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (productCode) REFERENCES products(productCode)
);

-- 8 Definir un trigger "Restock Product" que esté pendiente de los cambios efectuados en `orderdetails` y cada vez que se agregue una nueva orden revise la cantidad de productos 
-- pedidos (`quantityOrdered`) y compare con la cantidad en stock (`quantityInStock`) y si es menor a 10 genere un pedido en la tabla "Product Refillment" por 10 nuevos productos.
DELIMITER //
CREATE TRIGGER RestockProduct
AFTER INSERT ON orderdetails
FOR EACH ROW
BEGIN
    DECLARE stock_actual INT;
    
    SELECT quantityInStock INTO stock_actual
    FROM products
    WHERE productCode = NEW.productCode;
    
    IF (stock_actual - NEW.quantityOrdered) < 10 THEN
        INSERT INTO ProductRefillment (productCode, orderDate, quantity)
        VALUES (NEW.productCode, CURDATE(), 10);
    END IF;
END //
DELIMITER ;

-- 9 Crear un rol "Empleado" en la BD que establezca accesos de lectura a todas las tablas y accesos de creación de vistas.
CREATE ROLE 'Empleado';
GRANT SELECT ON classicmodels.* TO 'Empleado';
GRANT CREATE VIEW ON classicmodels.* TO 'Empleado';

-- CONSULTAS ADICIONALES
-- 1 Encontrar, para cada cliente de aquellas ciudades que comienzan por 'N', la menor y la mayor diferencia en días entre las fechas de sus pagos. 
-- No mostrar el id del cliente, sino su nombre y el de su contacto.
SELECT 
    c.customerName,
    c.contactFirstName,
    c.contactLastName,
    MIN(diferencia_dias) as menor_diferencia,
    MAX(diferencia_dias) as mayor_diferencia
FROM customers c
JOIN (
    SELECT 
        p1.customerNumber,
        DATEDIFF(p2.paymentDate, p1.paymentDate) as diferencia_dias
    FROM payments p1
    JOIN payments p2 ON p1.customerNumber = p2.customerNumber 
    WHERE p2.paymentDate > p1.paymentDate
) diferencias ON c.customerNumber = diferencias.customerNumber
WHERE c.city LIKE 'N%'
GROUP BY c.customerNumber, c.customerName, c.contactFirstName, c.contactLastName
HAVING COUNT(diferencias.diferencia_dias) > 0;

-- 2 Encontrar el nombre y la cantidad vendida total de los 10 productos más vendidos que, a su vez, representen al menos el 4% del total de productos,
--  contando unidad por unidad, de todas las órdenes donde intervienen. No utilizar LIMIT.
WITH total_productos AS (
    SELECT SUM(quantityOrdered) as total_general
    FROM orderdetails
),
productos_vendidos AS (
    SELECT 
        p.productName,
        SUM(od.quantityOrdered) as cantidad_vendida,
        (SUM(od.quantityOrdered) * 100.0 / tp.total_general) as porcentaje
    FROM products p
    JOIN orderdetails od ON p.productCode = od.productCode
    CROSS JOIN total_productos tp
    GROUP BY p.productCode, p.productName, tp.total_general
    HAVING porcentaje >= 4.0
),
productos_rankeados AS (
    SELECT 
        productName,
        cantidad_vendida,
        ROW_NUMBER() OVER (ORDER BY cantidad_vendida DESC) as ranking
    FROM productos_vendidos
)
SELECT productName, cantidad_vendida
FROM productos_rankeados
WHERE ranking <= 10;