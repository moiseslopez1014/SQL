# CREATE DATABASE tienda;
# USE tienda;


### CREATE

CREATE TABLE productos (
id int auto_increment primary key,
nombre varchar(50),
precio decimal(6,2),
stock int unsigned
);


CREATE TABLE clientes (
id int auto_increment primary key,
nombre varchar(50),
email varchar(50),
edad INT,
fechaNacimiento date
);

### ALTER

ALTER TABLE productos ADD COLUMN categorias VARCHAR(30);
ALTER TABLE productos CHANGE COLUMN categorias categoria VARCHAR(30);
ALTER TABLE productos DROP COLUMN categoria;
ALTER TABLE productos MODIFY COLUMN nombre varchar(70);

ALTER TABLE clientes ADD COLUMN edad int;

### DROP

DROP TABLE productos;
DROP TABLE clientes;

### TRUNCATE PARA ELIMINAR DATOS DE UNA TABLA


### INSERT

INSERT INTO productos (nombre, precio, stock, categoria)
VALUES ("Raton inalámbrico", 15.99, 30, "Periférico"),
('Teclado inalámbrico', 25.99, 14, 'Periférico');

INSERT INTO productos (nombre, precio) VALUES ('Monitor', 130);

INSERT INTO clientes (nombre, email, edad) VALUES ('Jozelui', 'jozelui@hotmail.com', 57),('Papadopoulos', 'papipoulos@hotmail.com', 89),('Mamipoulos', 'mamipoulos@hotmail.com', 85);



### SELECT

SELECT * FROM productos;
SELECT nombre AS nombreProducto FROM productos;

SELECT * FROM clientes;

#extraccion fechas
SELECT fechaNacimiento FROM clientes;
SELECT DAY(fechaNacimiento) AS diaNacimiento FROM clientes;
SELECT month(fechaNacimiento) AS mesNacimiento FROM clientes;
SELECT year(fechaNacimiento) AS annioNacimiento FROM clientes;
select concat(DAY(fechaNacimiento),'-',
MONTH(fechaNacimiento), '-',
YEAR(fechaNacimiento)) as fecha from clientes;




# CONCATENAR SALIDA

SELECT CONCAT(nombre, ' tiene este precio', precio) as nombreCompuesto FROM productos;

# Conteo de registros

SELECT COUNT(id) AS numeroProductos FROM productos;

ALTER TABLE clientes ADD COLUMN fechaNacimiento DATE;

SELECT * FROM clientes;

## UPDATE

UPDATE clientes
SET fechaNacimiento = '1988-08-08'
WHERE id = 3;

#DELETE
DELETE FROM clientes WHERE id = 5;

INSERT INTO clientes (nombre, email, edad)
VALUES ('Pepe Ramirez', 'pepe.ramirez@example.com', 27);