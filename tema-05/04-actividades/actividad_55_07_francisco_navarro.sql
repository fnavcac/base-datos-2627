-- Actividad 55
-- Francisco Rubén Navarro Cáceres
-- Fecha: 4/12

USE tipo_datos;

DROP TABLE IF EXISTS tipo_datos_fechas;

CREATE TABLE IF NOT EXISTS tipo_datos_fechas(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    fecha_nacimiento DATE,
    fecha_hora_nacimiento DATETIME,
    hora_llegada TIME(3),
    hora_salida TIME(3),
    anno_nacimiento YEAR,
    anno_fundacion YEAR,
    fecha_hora_salida TIMESTAMP(4),
    fecha_hora_llegada TIMESTAMP(4),
    fecha_hora_actual TIMESTAMP(2) DEFAULT CURRENT_TIMESTAMP(2),
    edad YEAR,
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)ENGINE=InnoDB;

INSERT INTO tipo_datos_fechas VALUES(
	null,
    '1999-02-12',
    '1999-02-12 01:49:50',
    '00:00:00.000',
    '23:12:44.567',
    '1999',
    '2003',
    '2020-01-11 10:10:50',
    '2020-03-11 10:15:50',
    '2026-12-04 12:15:07',
    '1999',
    DEFAULT,
    DEFAULT
),(
	null,
    '1999-02-12',
    '1999-02-12 01:49:50',
    '00:00:00.000',
    '23:12:44.567',
    '1999',
    '2003',
    '2020-01-11 10:10:50',
    '2020-03-11 10:15:50',
    '2026-12-04 12:15:07',
    '1999',
    DEFAULT,
    DEFAULT
),(
	null,
    '1999-02-12',
    '1999-02-12 01:49:50',
    '00:00:00.000',
    '23:12:44.567',
    '1999',
    '2003',
    '2020-01-11 10:10:50',
    '2020-03-11 10:15:50',
    '2026-12-04 12:15:07',
    '1999',
    DEFAULT,
    DEFAULT
)