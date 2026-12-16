-- Actividad 510
-- Tema 5: Lenguaje SQL - DDL
-- Francisco Rubén Navarro Cáceres
-- Fecha: 16/12

DROP DATABASE IF EXISTS restricciones_check;

CREATE DATABASE IF NOT EXISTS restricciones_check
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

USE restricciones_check;

DROP TABLE IF EXISTS comparacion;

-- Se puede poner a nivel de columna, aislado o tabla con CONSTRAINT

-- Los voy a poner con CONSTRAINT ch_tabla_campo
-- No voy a indicar los campos obligatorios, me voy a centrar en los CHECK

-- Tabla Comparación
CREATE TABLE IF NOT EXISTS comparacion(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    importe DECIMAL(10,2),
    saldo DECIMAL(10,2),
    nombre VARCHAR(40) NULL,
    apellidos VARCHAR(50) NULL,
    n_beneficiarios INT,
    n_asignaturas TINYINT,
    beca BOOLEAN,
    importe_beca DECIMAL(10,2),
    n_goles SMALLINT,
    anno_nacimiento SMALLINT,
    fec_nacimiento DATE,
    hora_llegada TIME,
    
    CONSTRAINT ch_comparacion_importe
		CHECK (importe > 400),
    CONSTRAINT ch_comparacion_saldo
        CHECK (saldo < 0),
    CONSTRAINT ch_comparacion_nombre
        CHECK (nombre IS NULL),
    CONSTRAINT ch_comparacion_apellidos
        CHECK (apellidos IS NULL),
    CONSTRAINT ch_comparacion_n_beneficiarios
        CHECK (n_beneficiarios >= 5),
    CONSTRAINT ch_comparacion_n_asignatura
        CHECK (n_asignaturas <= 5),
    CONSTRAINT ch_comparacion_beca
        CHECK (beca = TRUE),
    CONSTRAINT ch_comparacion_importe_beca
        CHECK (importe_beca < 2500),
    CONSTRAINT ch_comparacion_n_goles
        CHECK (n_goles > 20),
    CONSTRAINT ch_comparacion_anno_nacimiento
        CHECK (anno_nacimiento >= 1970),
    CONSTRAINT ch_comparacion_fec_nacimiento
        CHECK (fec_nacimiento < '2000-02-21'),
    CONSTRAINT ch_comparacion_hora_llegada
        CHECK (hora_llegada >= '12:00:00')
)ENGINE=InnoDB;

DROP TABLE IF EXISTS checkbetween;

-- Tabla Between
CREATE TABLE IF NOT EXISTS checkbetween (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    n_goles INT,
    sueldo DECIMAL(10,2),
    importe DECIMAL(10,2),
    cantidad SMALLINT,
    valor DECIMAL(10,2),
    tipo_descuento DECIMAL(4,2),
    precio DECIMAL(10,2),

    CONSTRAINT ch_checkbetween_n_goles
        CHECK (n_goles BETWEEN 20 AND 30),
    CONSTRAINT ch_checkbetween_sueldo
        CHECK (sueldo BETWEEN 2000 AND 3000),
    CONSTRAINT ch_checkbetween_importe
        CHECK (importe BETWEEN 400 AND 600),
    CONSTRAINT ch_checkbetween_cantidad
        CHECK (cantidad BETWEEN 5 AND 20),
    CONSTRAINT ch_checkbetween_valor
        CHECK (valor NOT BETWEEN 4 AND 7),
    CONSTRAINT ch_checkbetween_tipo_descuento
        CHECK (tipo_descuento BETWEEN 5.25 AND 20.50),
    CONSTRAINT ch_checkbetween_precio
        CHECK (precio BETWEEN 20 AND 30)
)ENGINE=InnoDB;

DROP TABLE IF EXISTS chekin;

-- Tabla In
CREATE TABLE IF NOT EXISTS chekin (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    provincia VARCHAR(50),
    poblacion VARCHAR(100),
    ciclo_estudio VARCHAR(20),
    valores TINYINT,
    nacionalidad VARCHAR(50),
    cod_empleado VARCHAR(30),
    nrp VARCHAR(30),
    dni VARCHAR(20),

    CONSTRAINT ch_chekin_provincia
        CHECK (provincia IN ('Cádiz', 'Málaga', 'Sevilla')),
    CONSTRAINT ch_chekin_poblacion
        CHECK (poblacion IN ('Ubrique', 'Villamartín', 'Prado del Rey', 'Olvera')),
    CONSTRAINT ch_chekin_ciclo_estudio
        CHECK (ciclo_estudio IN ('ESO', 'BACH', 'MEDIO', 'SUPERIOR', 'ADULTOS')),
    CONSTRAINT ch_chekin_valores
        CHECK (valores IN (1, 2, 5, 8, 9)),
    CONSTRAINT ch_chekin_nacionalidad
        CHECK (nacionalidad IN ('España', 'Brasil', 'Portugal', 'Argentina', 'Italia')),
    CONSTRAINT ch_chekin_cod_empleado
        CHECK (cod_empleado LIKE '_AB%'),
    CONSTRAINT ch_chekin_nrp
        CHECK (nrp LIKE '%Z'),
    CONSTRAINT ch_chekin_dni
        CHECK (dni LIKE '25%')
)ENGINE=InnoDB;