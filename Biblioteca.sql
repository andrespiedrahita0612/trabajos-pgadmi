--Crear esquema para la base de datos

CREATE SCHEMA IF NOT EXISTS biblioteca;

--Tablas para la base de dato

--Tabla autores

CREATE TABLE IF NOT EXISTS biblioteca.autores(
Id_autor INT UNIQUE NOT NULL PRIMARY KEY,
nombre_autor VARCHAR (50) NOT NULL,
pais_origen VARCHAR (50) NOT NULL,
año_naci DATE NOT NULL
);

--Tabla categoria

CREATE TABLE IF NOT EXISTS biblioteca.categorias(
Id_categoria INT UNIQUE NOT NULL PRIMARY KEY,
nombre_cat VARCHAR (50) UNIQUE NOT NULL
);

--Tabla libros

CREATE TABLE IF NOT EXISTS biblioteca.libros(
Id_libro INT UNIQUE NOT NULL PRIMARY KEY,
nombre_libro VARCHAR (100) NOT NULL,
año_publi DATE NOT NULL,
CHECK (año_publi BETWEEN DATE '1450-01-01' AND DATE '2026-12-31'),
paginas BIGINT NOT NULL, 
CHECK (paginas > 0),
Id_autor INT NOT NULL,
Id_categoria INT NOT NULL,
CONSTRAINT fk_autor FOREIGN KEY (Id_autor) REFERENCES biblioteca.autores (Id_autor),
CONSTRAINT fk_categotia FOREIGN KEY (Id_categoria) REFERENCES biblioteca.categorias (Id_categoria)
);