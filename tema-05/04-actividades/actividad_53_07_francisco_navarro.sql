-- Actividad 53
-- Francisco Rubén Navarro Cáceres
-- Fecha: 3/12

-- Ejercicio 1. Borrar la batipos_datos_numse de datos si existe tipos_datos.
DROP DATABASE IF EXISTS tipos_datos;


-- Ejercicio 2. Crear la base de datos tipo_datos con juego e caracteres UTF8MB4 con colección UTF8MB4_GENERAL_CI
CREATE DATABASE IF NOT EXISTS tipo_datos
	DEFAULT CHARACTER SET utf8mb4
	DEFAULT COLLATE utf8mb4_general_ci;

USE tipo_datos;

-- Ejercicio 3. Borrar la Tabla tipos_datos_num si existe 
DROP TABLE IF EXISTS tipos_datos_num;


-- Ejercicio 4. Crear la Tabla tipos_datos_num si no existe, la cual ha de incluir las siguientes columnas:
CREATE TABLE IF NOT EXISTS tipos_datos_num (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    num_camiseta TINYINT UNSIGNED,
    diferencia_goles TINYINT,
    goles_afavor TINYINT UNSIGNED,
    goles_encontra TINYINT UNSIGNED,
    num_habitantes INT UNSIGNED,
    humedad FLOAT(4,3), -- Por decreto, los tantos por ciento se almacenan como esto
    precipitaciones TINYINT UNSIGNED,
    temperatura_maxima FLOAT(5,2),
    temperatura_minima FLOAT(5,2),
    velocidad_viento SMALLINT UNSIGNED,
    altura SMALLINT UNSIGNED,
    precio DECIMAL(10,2), -- Por decreto el precio, sueldo, saldo y demas es DECIMAL(10,2)
    sueldo DECIMAL(10,2),
    seno DOUBLE(30,29),
    coseno DOUBLE(30,29),
    tangente SMALLINT UNSIGNED
) ENGINE=InnoDB;

-- Ejercicio 5. Añadir al menos tres registros en la tabla anterior y comprobar que los datos se han añadido correctamente. El primer registro tendrá valores máximos, el segundo valores intermedios y el tercero valores mínimos.
INSERT INTO tipos_datos_num (
	num_camiseta, diferencia_goles, goles_afavor, goles_encontra, num_habitantes, humedad,
    precipitaciones, temperatura_maxima, temperatura_minima, velocidad_viento, altura,
    precio, sueldo, seno, coseno, tangente
) VALUES (
	-- Maximos
	255, 127, 255, 255, 4294967295, 1.00, 9999.99,
	999.99, 999.99, 300, 16777215,
	99999999.99, 99999999.99, 1.00, 1.00, 1.00
),
(
	-- Intermedios
	128, 0, 128, 128, 2147483647, 0.50, 5000.00,
	0.00, 0.00, 150, 8388607,
	50000000.00, 50000000.00, 0.00, 0.00, 0.00
),
(
	-- Minimos
	0, -128, 0, 0, 0, 0.00, 0.00,
	-999.99, -999.99, 0, 0,
	0.00, 0.00, -1.00, -1.00, -1.00
);


SELECT * FROM tipos_datos_num;
