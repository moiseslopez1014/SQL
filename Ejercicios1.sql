/*-- Comando para crear una base de datos
CREATE DATABASE Ejercicio1;

-- Seleccionar esa base de datos
USE Ejercicio1;

-- Crear tabla en la base de datos
CREATE TABLE Nacionalidades (
    nacionalidad_id INT AUTO_INCREMENT,
    nombre_nacionalidad VARCHAR(100) NOT NULL,
    PRIMARY KEY (nacionalidad_id)
);
-- Insertar algunos valores de ejemplo en Nacionalidades
INSERT INTO Nacionalidades (nombre_nacionalidad) 
VALUES 
    ('Española'),
    ('Argentina'),
    ('Mexicana'),
    ('Francesa'),
    ('Italiana');
-- Crear la tabla Usuarios con más columnas
CREATE TABLE Usuarios (
    usuario_id INT AUTO_INCREMENT,
    nombre_usuario VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    fecha_nacimiento DATE,
    direccion VARCHAR(255),
    telefono VARCHAR(20),
    estado_activacion BOOLEAN DEFAULT TRUE, 
    nacionalidad_id INT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
    PRIMARY KEY (usuario_id),
    FOREIGN KEY (nacionalidad_id) REFERENCES Nacionalidades(nacionalidad_id)
);
-- Insertar algunos valores de ejemplo en Usuarios
INSERT INTO Usuarios (nombre_usuario, email, fecha_nacimiento, direccion, telefono, estado_activacion, nacionalidad_id) 
VALUES 
    ('Juan Pérez', 'juan.perez@example.com', '1990-05-15', 'Calle Falsa 123, Madrid', null , TRUE, 1),
    ('Carlos García', 'carlos.garcia@example.com', '1985-08-22', 'Avenida Libertador 456, Buenos Aires', '222333444', TRUE, 2),
    ('María Rodríguez', 'maria.rodriguez@example.com', '1992-12-30', 'Calle 10 de Julio 789, Ciudad de México', '333444555', TRUE, 3),
    ('Sophie Dupont', 'sophie.dupont@example.com', '1988-07-10', 'Rue de Paris 22, París', '666888555', FALSE, 4),
    ('Luca Bianchi', 'luca.bianchi@example.com', '1995-03-25', 'Via Roma 101, Roma', '888999555', TRUE, 5);
*/

###1
SELECT * FROM Nacionalidades;

###2
SELECT * FROM Usuarios WHERE usuario_id=1;

###3
SELECT * FROM Usuarios WHERE telefono is null;

###4
SELECT * FROM Usuarios WHERE direccion like '%Madrid%';

###5

SELECT nombre_usuario AS nombre,email from Usuarios WHERE telefono Like '%555';

###6
SELECT telefono FROM Usuarios WHERE nombre_usuario like 'C%' and nombre_usuario like '%a';

###7
SELECT fecha_nacimiento, DAY(fecha_nacimiento) AS dia, month(fecha_nacimiento) as mes, YEAR(fecha_nacimiento) as anno from Usuarios;

###8
SELECT COUNT(usuario_id) as cantidad_usuarios FROM Usuarios;
SELECT COUNT(nacionalidad_id) as cantidad_nacionalidades FROM Nacionalidades;

###9
SELECT COUNT(usuario_id) as genteDe1985 FROM usuarios WHERE YEAR(fecha_nacimiento) like '1985';

###10

SELECT CONCAT(nombre_usuario, ' tiene este numero: ', telefono) as InfoTel FROM Usuarios WHERE telefono IS NOT NULL;

###11
SELECT count(usuario_id) from Usuarios where email like '%.com';

###12 

SELECT COUNT(usuario_id) from Usuarios where telefono is NULL;

###13

select count(usuario_id) from Usuarios where telefono is null OR direccion is NUll;
