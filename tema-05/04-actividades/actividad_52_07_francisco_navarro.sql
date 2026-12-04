-- Actividad 5.2
-- Autor: Francisco Rubén Navarro Cáceres
-- Fecha: 03/12

-- Ejercicio 1.
-- Crear la base de datos ajedrez, usar siempre la cláusula IF NOT EXISTS. Indicar el juego de caracteres y la colección establecida por defecto.
CREATE DATABASE IF NOT EXISTS ajedrez
	DEFAULT CHARACTER SET utf8mb4
	DEFAULT COLLATE utf8mb4_general_ci;
    
-- Ejercicio 2.
-- Modificar la base de datos ajedrez para establecer el juego de caracteres inglés internacional así como la colección correspondiente.
ALTER DATABASE ajedrez
	DEFAULT CHARACTER SET latin1
    DEFAULT COLLATE latin1_general_ci;

-- Ejercicio 3.
-- Eliminar la base de datos ajedrez.
DROP DATABASE IF EXISTS ajedrez;

-- Ejercicio 4.
-- Crear la base de datos futbol, usar el juego de caracteres utf16 y la colección utf16_general_ci'
CREATE DATABASE IF NOT EXISTS futbol
	DEFAULT CHARACTER SET utf16
	DEFAULT COLLATE utf16_general_ci;

-- Ejercicio 5.
-- Modificar la base de datos futbol para cambiar al juego de caracteres UTF8MB4 y la colección 'utf8mb4_general_ci'
ALTER DATABASE futbol
	DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

-- Ejercicio 6.
-- Eliminar definitivamente la base de datos futbol
DROP DATABASE IF EXISTS futbol;