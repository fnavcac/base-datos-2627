-- Actividad 511
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 16/12

USE restricciones_check;

DROP TABLE IF EXISTS operadorlike;

CREATE TABLE IF NOT EXISTS operadorlike(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(255),
    nombre VARCHAR(40),
    email VARCHAR(100),
    password_contrasena VARCHAR(255),
    c_postal CHAR(5),
    codigo CHAR(7),

    CONSTRAINT ch_operadorlike_descripcion
        CHECK (descripcion LIKE 'a%'),
    CONSTRAINT ch_operadorlike_nombre
        CHECK (nombre LIKE 'ju%'),
    CONSTRAINT ch_operadorlike_email
        CHECK (email LIKE '%@%'),
    CONSTRAINT ch_operadorlike_password_contrasena
        CHECK (password_contrasena LIKE '__M____%'),
    CONSTRAINT ch_operadorlike_cpostal
        CHECK (c_postal LIKE '11___'),
    CONSTRAINT ch_operadorlike_codigo
        CHECK (codigo LIKE 'ES____9')
)ENGINE=InnoDB;