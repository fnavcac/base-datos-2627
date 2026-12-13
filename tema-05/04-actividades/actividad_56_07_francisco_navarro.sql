-- Actividad 56
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 11/12

-- Ejercicio 1.
USE test;

DROP TABLE IF EXISTS alumnos;

CREATE TABLE IF NOT EXISTS alumnos(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20),
    apellidos VARCHAR(45),
    dni CHAR(9),
    fecha_nac DATE,
    edad TINYINT UNSIGNED,
    poblacion VARCHAR(20),
    direccion VARCHAR(255),
    c_postal CHAR(4),
    provincia VARCHAR(20),
    nacionalidad VARCHAR(20),
    telefono VARCHAR(13),
    email VARCHAR(40)
) ENGINE=InnoDB;


-- Ejercicio 2.
DROP TABLE IF EXISTS articulos;

CREATE TABLE IF NOT EXISTS articulos(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    descripcion TEXT,
    referencia VARCHAR(20),
    precio_coste DECIMAL(10,2),
    precio_venta DECIMAL(10,2),
    descuento DOUBLE(3,2),
    imagen BLOB,
    categoria VARCHAR(30),
    stock INT UNSIGNED,
    stock_min INT UNSIGNED,
    stock_max INT UNSIGNED
)  ENGINE=InnoDB;


-- Ejercicio 3.
DROP TABLE IF EXISTS registro_llegadas;

CREATE TABLE IF NOT EXISTS registro_llegadas(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    fecha_hora_salida TIMESTAMP,
    fecha_hora_llegada TIMESTAMP,
    tiempo_realizado TIME,
    id_corredor INT UNSIGNED
) ENGINE=InnoDB;