-- Actividad 58
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 12/12

DROP DATABASE IF EXISTS horarios;

CREATE DATABASE IF NOT EXISTS horarios
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;


USE horarios;


DROP TABLE IF EXISTS departamentos;

CREATE TABLE IF NOT EXISTS departamentos (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    cod_departamento CHAR(3) UNIQUE NOT NULL
)ENGINE=InnoDB;


DROP TABLE IF EXISTS profesor;

CREATE TABLE IF NOT EXISTS profesor (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(40) NOT NULL,
    email VARCHAR(40) UNIQUE,
    fecha_ingreso TIMESTAMP NOT NULL,
    especialidad VARCHAR(20) NOT NULL,
    nrp VARCHAR(30) UNIQUE NOT NULL,
    id_departamento INT UNSIGNED,
    
    FOREIGN KEY (id_departamento) REFERENCES departamentos (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
    
    -- Tambien se puede con CONSTRAINT
    -- CONSTRAINT fk_profesor_departamento FOREIGN KEY (id_departamento)
    -- REFERENCES departamentos (id)
    -- ON DELETE RESTRICT ON UPDATE CASCADE
    
)ENGINE=InnoDB;


DROP TABLE IF EXISTS asignatura;

CREATE TABLE IF NOT EXISTS asignatura (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30),
    nivel CHAR(4),
    codigo_asig CHAR(7) UNIQUE,
    horas INT UNSIGNED,
    id_departamento INT UNSIGNED,
    
    FOREIGN KEY (id_departamento) REFERENCES departamentos (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
)ENGINE=InnoDB;


DROP TABLE IF EXISTS horario;

CREATE TABLE IF NOT EXISTS horario (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    profesor_id INT UNSIGNED NOT NULL,
    dia TINYINT(1) UNSIGNED,
    tramo TINYINT(1) UNSIGNED,
    turno TINYINT(1) UNSIGNED,
    id_asignatura INT UNSIGNED NOT NULL,
    horas TINYINT UNSIGNED,
    
    FOREIGN KEY (profesor_id) REFERENCES profesor (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_asignatura) REFERENCES asignatura (id)
    ON DELETE RESTRICT ON UPDATE RESTRICT
)ENGINE=InnoDB;


