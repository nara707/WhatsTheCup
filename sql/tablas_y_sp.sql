DROP TABLE IF EXISTS calificacion;

CREATE TABLE calificacion (
  id int(11) NOT NULL AUTO_INCREMENT,
  publicacion_id int(11) NOT NULL,
  usuario_id int(11) NOT NULL,
  estrellas tinyint(4) NOT NULL CHECK (estrellas in (1,2,3)),
  valor decimal(3,1) GENERATED ALWAYS AS (case estrellas when 1 then 1.0 when 2 then 2.5 when 3 then 5.0 end) STORED,
  fecha datetime DEFAULT current_timestamp(),
  PRIMARY KEY (id),
  UNIQUE KEY publicacion_id (publicacion_id, usuario_id),
  KEY calificacion_ibfk_2 (usuario_id),
  CONSTRAINT calificacion_ibfk_1 FOREIGN KEY (publicacion_id) REFERENCES publicacion (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT calificacion_ibfk_2 FOREIGN KEY (usuario_id) REFERENCES usuario (ID_USUARIO)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS categorias;

CREATE TABLE categorias (
  id int(11) NOT NULL AUTO_INCREMENT,
  nombre varchar(100) NOT NULL,
  CreadoAdmin int(11) DEFAULT NULL,
  PRIMARY KEY (id),
  KEY categorias_ibfk_1 (CreadoAdmin),
  CONSTRAINT categorias_ibfk_1 FOREIGN KEY (CreadoAdmin) REFERENCES usuario (ID_USUARIO)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS comentario;

CREATE TABLE comentario (
  id int(11) NOT NULL AUTO_INCREMENT,
  comentario text NOT NULL,
  estatus tinyint(4) DEFAULT 1,
  fecha_creacion datetime DEFAULT current_timestamp(),
  fecha_edicion datetime DEFAULT NULL,
  publicacion_id int(11) NOT NULL,
  usuario_id int(11) NOT NULL,
  PRIMARY KEY (id),
  KEY publicacion_id (publicacion_id),
  KEY comentario_ibfk_2 (usuario_id),
  CONSTRAINT comentario_ibfk_1 FOREIGN KEY (publicacion_id) REFERENCES publicacion (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT comentario_ibfk_2 FOREIGN KEY (usuario_id) REFERENCES usuario (ID_USUARIO)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS multimedia;

CREATE TABLE multimedia (
  id int(11) NOT NULL AUTO_INCREMENT,
  nombre_archivo varchar(255) DEFAULT NULL,
  tipo_mime varchar(100) DEFAULT NULL,
  contenido longblob NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS multimedia_mundial;

CREATE TABLE multimedia_mundial (
  id int(11) NOT NULL AUTO_INCREMENT,
  multimedia_id int(11) NOT NULL,
  mundial_id int(11) NOT NULL,
  es_banner tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 si es el banner principal, 0 si es de la galeria',
  es_copa tinyint(1) NOT NULL DEFAULT 0,
  es_mascota tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY multimedia_id (multimedia_id),
  KEY mundial_id (mundial_id),
  CONSTRAINT multimedia_mundial_ibfk_1 FOREIGN KEY (multimedia_id) REFERENCES multimedia (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT multimedia_mundial_ibfk_2 FOREIGN KEY (mundial_id) REFERENCES mundial (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS multimedia_publicacion;

CREATE TABLE multimedia_publicacion (
  id int(11) NOT NULL AUTO_INCREMENT,
  estatus tinyint(4) DEFAULT 1,
  multimedia_id int(11) NOT NULL,
  publicacion_id int(11) NOT NULL,
  PRIMARY KEY (id),
  KEY multimedia_id (multimedia_id),
  KEY publicacion_id (publicacion_id),
  CONSTRAINT multimedia_publicacion_ibfk_1 FOREIGN KEY (multimedia_id) REFERENCES multimedia (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT multimedia_publicacion_ibfk_2 FOREIGN KEY (publicacion_id) REFERENCES publicacion (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS mundial;

CREATE TABLE mundial (
  id int(11) NOT NULL AUTO_INCREMENT,
  anio year(4) NOT NULL,
  titulo varchar(100) NOT NULL,
  descripcion text DEFAULT NULL,
  equipos text DEFAULT NULL,
  formato text DEFAULT NULL,
  estadios text DEFAULT NULL,
  partidos text DEFAULT NULL,
  estadisticas text DEFAULT NULL,
  entrevistas text DEFAULT NULL,
  incidentes text DEFAULT NULL,
  polemicas text DEFAULT NULL,
  jugadas text DEFAULT NULL,
  CreadoAdmin int(11) DEFAULT NULL,
  ModificadoAdmin int(11) DEFAULT NULL,
  detalles longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(detalles)),
  PRIMARY KEY (id),
  KEY mundial_ibfk_1 (CreadoAdmin),
  KEY mundial_ibfk_2 (ModificadoAdmin),
  CONSTRAINT mundial_ibfk_1 FOREIGN KEY (CreadoAdmin) REFERENCES usuario (ID_USUARIO),
  CONSTRAINT mundial_ibfk_2 FOREIGN KEY (ModificadoAdmin) REFERENCES usuario (ID_USUARIO)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS pais;

CREATE TABLE pais (
  id int(11) NOT NULL AUTO_INCREMENT,
  pais varchar(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS publicacion;

CREATE TABLE publicacion (
  id int(11) NOT NULL AUTO_INCREMENT,
  titulo varchar(150) NOT NULL,
  descripcion text DEFAULT NULL,
  fecha_publicacion datetime DEFAULT current_timestamp(),
  fecha_aprobacion datetime DEFAULT NULL,
  estatus enum('pendiente','aprobada','rechazada') DEFAULT 'pendiente',
  categoria_id int(11) DEFAULT NULL,
  mundial_id int(11) DEFAULT NULL,
  autor_id int(11) NOT NULL,
  AprobadoAdmin int(11) DEFAULT NULL,
  PRIMARY KEY (id),
  KEY categoria_id (categoria_id),
  KEY mundial_id (mundial_id),
  KEY publicacion_ibfk_3 (autor_id),
  KEY publicacion_ibfk_4 (AprobadoAdmin),
  CONSTRAINT publicacion_ibfk_1 FOREIGN KEY (categoria_id) REFERENCES categorias (id) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT publicacion_ibfk_2 FOREIGN KEY (mundial_id) REFERENCES mundial (id) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT publicacion_ibfk_3 FOREIGN KEY (autor_id) REFERENCES usuario (ID_USUARIO),
  CONSTRAINT publicacion_ibfk_4 FOREIGN KEY (AprobadoAdmin) REFERENCES usuario (ID_USUARIO)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS sede;

CREATE TABLE sede (
  id int(11) NOT NULL AUTO_INCREMENT,
  mundial_id int(11) NOT NULL,
  sede_id int(11) NOT NULL,
  PRIMARY KEY (id),
  KEY mundial_id (mundial_id),
  KEY sede_id (sede_id),
  CONSTRAINT sede_ibfk_1 FOREIGN KEY (mundial_id) REFERENCES mundial (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT sede_ibfk_2 FOREIGN KEY (sede_id) REFERENCES pais (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



DROP TABLE IF EXISTS usuario;

CREATE TABLE usuario (
  ID_USUARIO int(11) NOT NULL AUTO_INCREMENT,
  NOMBRES varchar(20) NOT NULL,
  APELLIDO_P varchar(20) NOT NULL,
  APELLIDO_M varchar(20) NOT NULL,
  CORREO varchar(30) NOT NULL,
  CONTRASENNA varchar(255) NOT NULL,
  IMAGEN_PERFIL longblob DEFAULT NULL,
  NACIMIENTO date NOT NULL,
  GENERO enum('M', 'F') NOT NULL,
  PAIS_ORIGEN varchar(20) NOT NULL,
  NACIONALIDAD varchar(20) NOT NULL,
  TIPO_USUARIO enum('ADMIN', 'USUARIO') NOT NULL,
  FECHA_REGISTRO datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (ID_USUARIO),
  UNIQUE KEY uq_usuario_correo (CORREO)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
