-- Actividad 59
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 12/12

DROP DATABASE IF EXISTS restricciones_default;

CREATE DATABASE IF NOT EXISTS restricciones_default
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

USE restricciones_default;


DROP TABLE IF EXISTS res_dafault;

CREATE TABLE IF NOT EXISTS res_dafault (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    poblacion VARCHAR(20) DEFAULT 'Ubrique',
    provincia VARCHAR(20) DEFAULT 'Cadiz',
    nacionalidad VARCHAR(20) DEFAULT 'España',
    precio DECIMAL(10,2) DEFAULT 10.20,
    sueldo DECIMAL(10,2) DEFAULT 1500,
    fecha_hora_llegada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_llegada DATE DEFAULT CURRENT_TIMESTAMP,
    hora_llegada TIME DEFAULT CURRENT_TIMESTAMP,
    casado BOOLEAN DEFAULT 1,
    carnet_conducir BOOLEAN DEFAULT 1
)ENGINE=InnoDB;

INSERT INTO res_dafault VALUE (
	null,
    'Villamartin',
    DEFAULT,
    DEFAULT,
    40.5,
    1800,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    0,
    0
),(
	null,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    80.75,
    2000,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    0
),(
	null,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT,
    DEFAULT
);