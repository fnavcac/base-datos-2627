-- Actividad 54
-- Francisco Rubén Navarro Cáceres
-- Fecha: 4/12

USE tipo_datos;

DROP TABLE IF EXISTS tipo_datos_string;

CREATE TABLE IF NOT EXISTS tipo_datos_string(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    codigo_postal CHAR(5),
    telefono CHAR(13),
    apellidos VARCHAR(40),
    nombre VARCHAR(20),
    historial TEXT,
    direccion VARCHAR(100),
    provincia VARCHAR(20),
    observaciones TEXT,
    contenido_libro LONGTEXT,
    categoria ENUM('primera', 'segunda', 'primera_ref', 'segunda_ref', 'tercera_ref'),
    idiomas SET('español', 'frances', 'ingles', 'arabe', 'chino'),
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tipo_datos_string VALUES (
	null,
    '11600',
    '0034678123456',
    'Garcia Perez',
    'Juan',
    ' Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum commodo nec tortor a condimentum. Nam aliquam feugiat dolor eu ultricies. Ut tincidunt hendrerit sodales. Interdum et malesuada fames ac ante ipsum primis in faucibus. Phasellus quis magna in erat iaculis porttitor. Nulla non dolor quis ligula egestas condimentum. Donec aliquet lectus a dolor mattis tempus. Sed nec nunc ac justo luctus cursus id nec purus.  Nam a accumsan neque. Curabitur a nibh eget risus pretium efficitur non a augue. Nulla dapibus sed diam vitae commodo. In vel convallis leo. Donec faucibus eleifend dolor, nec cursus nunc dapibus non. Vestibulum tortor. ',
    'avd de correos, 45 -portal 200',
    'Cádiz',
    ' Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam vitae tortor id nibh tempor ornare a eget magna. Mauris et mauris mauris. Interdum et malesuada fames ac ante ipsum primis in faucibus. Nulla semper eget purus sit amet tincidunt. Phasellus sit amet nisi et tortor lobortis commodo. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Phasellus bibendum odio arcu, at dapibus turpis mollis nec. Morbi cursus aliquam dolor, id egestas lorem vestibulum sed. Nullam pellentesque urna sed nisl auctor cursus. Cras id arcu sed velit iaculis fermentum. Aenean rutrum suscipit odio luctus interdum. Integer nec bibendum diam. Quisque fermentum dolor quis quam egestas, eget vehicula mi pretium. Aenean blandit volutpat placerat. Sed sed mi eget elit rutrum sagittis. Ut at nibh rutrum, consectetur justo et, consectetur urna. Nulla interdum arcu magna, porta lacinia ligula feugiat eget. Cras consectetur, sapien non iaculis fermentum, magna massa vulputate dui, ac auctor felis massa vitae ante. Vivamus auctor, turpis ut vulputate feugiat, velit lacus fermentum nulla, ut pharetra lorem magna rhoncus felis.
		Nunc euismod sodales metus a rutrum. Etiam at aliquam quam. Nullam eget lacus et nulla pharetra tempus. Praesent mollis euismod purus, in aliquam risus consectetur ut. Vestibulum. ',
	' Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam vitae tortor id nibh tempor ornare a eget magna. Mauris et mauris mauris. Interdum et malesuada fames ac ante ipsum primis in faucibus. Nulla semper eget purus sit amet tincidunt. Phasellus sit amet nisi et tortor lobortis commodo. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Phasellus bibendum odio arcu, at dapibus turpis mollis nec. Morbi cursus aliquam dolor, id egestas lorem vestibulum sed. Nullam pellentesque urna sed nisl auctor cursus. Cras id arcu sed velit iaculis fermentum. Aenean rutrum suscipit odio luctus interdum. Integer nec bibendum diam. Quisque fermentum dolor quis quam egestas, eget vehicula mi pretium. Aenean blandit volutpat placerat. Sed sed mi eget elit rutrum sagittis. Ut at nibh rutrum, consectetur justo et, consectetur urna. Nulla interdum arcu magna, porta lacinia ligula feugiat eget. Cras consectetur, sapien non iaculis fermentum, magna massa vulputate dui, ac auctor felis massa vitae ante. Vivamus auctor, turpis ut vulputate feugiat, velit lacus fermentum nulla, ut pharetra lorem magna rhoncus felis.
		Nunc euismod sodales metus a rutrum. Etiam at aliquam quam. Nullam eget lacus et nulla pharetra tempus. Praesent mollis euismod purus, in aliquam risus consectetur ut. Vestibulum. ',
	'primera',
    'español,frances',
    DEFAULT,
    DEFAULT
)