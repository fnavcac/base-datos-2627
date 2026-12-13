-- Actividad 57
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 12/12

USE test;

DROP TABLE IF EXISTS pacientes;

CREATE TABLE IF NOT EXISTS pacientes(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(45) NOT NULL,
    nss CHAR(12) NOT NULL,
    email VARCHAR(40),
    telefono VARCHAR(13),
    poblacion VARCHAR(20) NOT NULL,
    expediente TEXT NOT NULL,
    dni CHAR(9) NOT NULL,
    historial_clinico TEXT NOT NULL,
    fecha_nac DATE NOT NULL,
    edad TINYINT UNSIGNED NOT NULL
) ENGINE=InnoDB;