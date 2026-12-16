-- Actividad 512
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 14/12

-- 1. Eliminamos la base de datos si existe
DROP DATABASE IF EXISTS taller;

-- 2. Creamos la base de datos
CREATE DATABASE IF NOT EXISTS taller;

-- 3. Usamos la base de datos
USE taller;

-- 4. Creamos la tabla máquinas
DROP TABLE IF EXISTS maquina;

CREATE TABLE IF NOT EXISTS maquina(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fecha_compra DATE NOT NULL,
    valor DECIMAL(10, 2) NOT NULL
);

-- 5. Creamos la tabla artículos
DROP TABLE IF EXISTS articulo;

CREATE TABLE IF NOT EXISTS articulo(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    coste DECIMAL(10, 2) NOT NULL
);

-- 6. Cremaos la tabla parte de producción
DROP TABLE IF EXISTS parte_produccion;

CREATE TABLE IF NOT EXISTS parte_produccion(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    num_parte INT UNSIGNED NOT NULL UNIQUE,	
    fecha_emision DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_final DATETIME,
    coste DECIMAL(10, 2) NOT NULL
);

-- 8. Creamos la tabla talleres
DROP TABLE IF EXISTS talleres;

CREATE TABLE IF NOT EXISTS talleres(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    funcion VARCHAR(100) NOT NULL,
    nombre VARCHAR(25) NOT NULL,
    jefe_id INT UNSIGNED NOT NULL
    
);

-- Para evitar el problema de los foreign key que referenciarn a dos tablas las ponemos al final

-- 7. Creamos la tabla empleados
DROP TABLE IF EXISTS empleados;

CREATE TABLE IF NOT EXISTS empleados(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(25) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    dni CHAR(9) NOT NULL UNIQUE,
    taller_id INT UNSIGNED NOT NULL
    
);

-- 9. Creamos la tabla maquina_utiliza_taller
DROP TABLE IF EXISTS maquina_utiliza_taller;

CREATE TABLE IF NOT EXISTS maquina_utiliza_taller(
	taller_id INT UNSIGNED NOT NULL,
    maquina_id INT UNSIGNED NOT NULL,
    inicio DATETIME,
    fin DATETIME,
    -- tiempo es derivado
    tiempo TIME,
    
    CONSTRAINT pk_maquina_utiliza_taller
		PRIMARY KEY (taller_id, maquina_id)
);

-- 10. Creamos la tabla partes_produccion_talleres
DROP TABLE IF EXISTS partes_produccion_talleres;

CREATE TABLE IF NOT EXISTS partes_produccion_talleres(
	taller_id INT UNSIGNED NOT NULL,
    parte_produccion_id INT UNSIGNED NOT NULL,
    
    CONSTRAINT pk_partes_produccion_talleres
		PRIMARY KEY (taller_id, parte_produccion_id)
);

-- 11. Creamos la tabla fabrica
DROP TABLE IF EXISTS fabrica;

CREATE TABLE IF NOT EXISTS fabrica(
	parte_produccion_id INT UNSIGNED NOT NULL,
    articulo_id INT UNSIGNED NOT NULL,
    tiempo TIME,
    cantidad INT,
    
    CONSTRAINT pk_fabrica
		PRIMARY KEY (parte_produccion_id, articulo_id)
);

-- Ponemos todas las FK al final
-- CONSTRAINT
ALTER TABLE talleres
ADD CONSTRAINT fk_talleres_jefe_id
    FOREIGN KEY (jefe_id) REFERENCES empleados (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE empleados
ADD CONSTRAINT fk_empleados_taller_id
    FOREIGN KEY (taller_id) REFERENCES talleres (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;
    
ALTER TABLE maquina_utiliza_taller
ADD CONSTRAINT fk_maquina_utiliza_taller_taller_id
	FOREIGN KEY (taller_id) REFERENCES talleres (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;
    
ALTER TABLE maquina_utiliza_taller
ADD CONSTRAINT fk_maquina_utiliza_taller_maquina_id
	FOREIGN KEY (maquina_id) REFERENCES maquina (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE partes_produccion_talleres
ADD CONSTRAINT fk_partes_produccion_talleres_taller_id
	FOREIGN KEY (taller_id) REFERENCES talleres (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE partes_produccion_talleres
ADD CONSTRAINT fk_partes_produccion_talleres_parte_produccion_id
	FOREIGN KEY (parte_produccion_id) REFERENCES parte_produccion (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE fabrica
ADD CONSTRAINT fk_fabrica_parte_produccion_id
	FOREIGN KEY (parte_produccion_id) REFERENCES parte_produccion (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE fabrica
ADD CONSTRAINT fk_fabrica_articulo_id
	FOREIGN KEY (articulo_id) REFERENCES articulo (id)
    ON DELETE RESTRICT ON UPDATE CASCADE;