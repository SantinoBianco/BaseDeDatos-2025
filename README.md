# Bases de Datos — modelado y consultas SQL (2025)

Colección de trabajos prácticos de **Bases de Datos** realizados con **MySQL**. Incluye un modelo relacional propio para una plataforma audiovisual (**ShowHub**) y ejercicios con las bases de ejemplo **World**, **Sakila** y **ClassicModels**.

> Este es un repositorio de **scripts SQL y ejercicios académicos**, no una aplicación web ni un servidor en producción.

## Tecnologías y conceptos

- **Motor utilizado:** MySQL.
- **Lenguaje:** SQL.
- **Conceptos:** modelado relacional, claves primarias y foráneas, restricciones de integridad, consultas y subconsultas, `JOIN`, agrupaciones, vistas, procedimientos, funciones y triggers.

## Índice

| Trabajo | Contenido | Archivos |
| --- | --- | --- |
| **Práctico 1 — ShowHub** | Diseño de la base de datos de una plataforma audiovisual: clientes, empleados, roles, películas, series y relaciones entre entidades | [`Practico1.sql`](./Practico1.sql) |
| **Práctico 2 — World** | Construcción de esquema relacional y carga de datos geográficos | [`Practico2.sql`](./Practico2/Practico2.sql) · [datos](./Practico2/world-data.sql) |
| **Práctico 3** | Consultas sobre países, ciudades y lenguajes: `JOIN`, agregaciones y ordenamiento | [`Practico3.sql`](./Practico3.sql) |
| **Práctico 4** | Subconsultas, operadores de comparación, `EXISTS`, consultas correlacionadas | [`Practico4.sql`](./Practico4.sql) |
| **Práctico 5 — Sakila** | Consultas, modificaciones, triggers y procedimientos sobre la base de alquileres | [`Practico5.sql`](./Practico5/Practico5.sql) · [diagrama](./Practico5/diagram.png) |
| **Práctico 6 — ClassicModels** | Consultas comerciales, vistas, procedimientos almacenados y funciones | [`Practico6.sql`](./Practico6/Practico6.sql) · [diagrama](./Practico6/diagram.png) |

Los esquemas de muestra de Sakila y ClassicModels son **datos de terceros usados para aprendizaje**; las resoluciones están separadas en los archivos `Practico5.sql` y `Practico6.sql`.

## Cómo explorar los ejercicios

Para **leer** las consultas no hace falta instalar nada: abrí los archivos `.sql` directamente en GitHub.

Para **ejecutarlos**, necesitás un servidor MySQL y un cliente compatible (por ejemplo, MySQL CLI o MySQL Workbench).

### Clonar el repositorio

```bash
git clone https://github.com/SantinoBianco/BaseDeDatos-2025.git
cd BaseDeDatos-2025
```

### Opción A — Práctico 1: ShowHub

El primer script crea la base `showhub` e incluye definiciones de tablas y relaciones:

```bash
mysql -u root -p < Practico1.sql
```

El archivo puede incluir también consultas y modificaciones posteriores; **revisalo antes de ejecutarlo**.

### Opción B — Prácticos 2, 3 y 4: World

El Práctico 2 incluye un script de esquema y otro de datos:

```bash
mysql -u root -p < Practico2/Practico2.sql
mysql -u root -p < Practico2/world-data.sql
```

Luego podés ejecutar consultas de los siguientes prácticos:

```bash
mysql -u root -p < Practico3.sql
mysql -u root -p < Practico4.sql
```

Los scripts contienen sentencias `USE world`, por lo que **la base debe estar creada y cargada previamente**.

### Opción C — Práctico 5: Sakila

**Usá una instalación de prueba.** El script de esquema de Sakila contiene `DROP SCHEMA IF EXISTS sakila` y puede **recrear la base**.

```bash
mysql -u root -p < Practico5/sakila-schema.sql
mysql -u root -p < Practico5/sakila-data.sql
mysql -u root -p < Practico5/Practico5.sql
```

### Opción D — Práctico 6: ClassicModels

El script incluido crea y carga `classicmodels`; incluye sentencias que eliminan tablas existentes del esquema de prueba:

```bash
mysql -u root -p < Practico6/classicmodels.sql
mysql -u root -p < Practico6/Practico6.sql
```

## Consideraciones

- **No ejecutar sobre bases con datos importantes.** Varios scripts usan `CREATE`, `ALTER`, `UPDATE`, `DROP`, procedimientos y triggers.
- Algunos trabajos están escritos para estructuras concretas de las bases de ejemplo y pueden requerir la versión de MySQL correspondiente.
- Estos son **ejercicios de cursada**, no migraciones listas para producción. No se validó automáticamente la ejecución de todos los scripts en una instancia limpia.

## Competencias representadas

- **Diseño de esquemas relacionales** y definición de integridad referencial.
- **Consultas complejas** con combinaciones y agregaciones.
- **Lógica en la base de datos** mediante vistas, procedimientos y triggers.
- Uso de conjuntos de datos reales o de ejemplo para responder preguntas de negocio.

---

**Proyecto académico — FAMAF, Universidad Nacional de Córdoba (2025).**
