--eliminamos el public
DROP SCHEMA PUBLIC;

-- Creamos el esquema
DROP SCHEMA IF NOT EXISTS taller_sena;

-- Dominio para celulares colombianos
CREATE DOMAIN celular_co AS VARCHAR(10)


-- Dominio para correos
CREATE DOMAIN correo AS VARCHAR(100)


-- Dominio para documentos colombianos
CREATE DOMAIN documento_co AS VARCHAR(10)

-- EJERCICIO 3 - GESTION DE FICHAS SENA


-- Crear la tabla de programas
CREATE TABLE programas (
    id_programa SERIAL PRIMARY KEY,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    nivel VARCHAR(30) NOT NULL,
    duracion_meses INTEGER NOT NULL,

    CONSTRAINT chk_nivel CHECK
    (nivel IN ('técnico', 'tecnólogo', 'especialización'))
);


-- Crear la tabla de fichas
CREATE TABLE fichas (
    id_ficha SERIAL PRIMARY KEY,
    numero_ficha VARCHAR(20) UNIQUE NOT NULL,
    jornada VARCHAR(20) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    id_programa INTEGER NOT NULL,

    CONSTRAINT fk_programa FOREIGN KEY (id_programa)
    REFERENCES programas (id_programa),

    CONSTRAINT chk_jornada CHECK
    (jornada IN ('mañana', 'tarde', 'noche', 'mixta')),

    CONSTRAINT chk_fechas CHECK (fecha_fin > fecha_inicio)
);


-- Crear la tabla de aprendices
CREATE TABLE aprendices (
    id_aprendiz SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    correo correo NOT NULL,
    celular celular_co,
    id_ficha INTEGER NOT NULL,

    CONSTRAINT fk_ficha FOREIGN KEY (id_ficha)
    REFERENCES fichas (id_ficha)
);


-- Crear la tabla de instructores
CREATE TABLE instructores (
    id_instructor SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    correo correo NOT NULL,
    celular celular_co
);


-- Crear la tabla intermedia de asignaciones
CREATE TABLE asignaciones (
    id_asignacion SERIAL PRIMARY KEY,
    id_instructor INTEGER NOT NULL,
    id_ficha INTEGER NOT NULL,
    competencia VARCHAR(100) NOT NULL,
    horas_asignadas INTEGER NOT NULL,

    CONSTRAINT fk_instructor FOREIGN KEY (id_instructor)
    REFERENCES instructores (id_instructor),

    CONSTRAINT fk_ficha_asignacion FOREIGN KEY (id_ficha)
    REFERENCES fichas (id_ficha),

    CONSTRAINT chk_horas CHECK
    (horas_asignadas BETWEEN 1 AND 400),

    CONSTRAINT uq_asignacion UNIQUE
    (id_instructor, id_ficha, competencia)
);


-- Consular programas, fichs, aprendices, instructores y asignaciones del sena 
SELECT  FROM programas;
SELECT  FROM fichas;
SELECT  FROM aprendices;
SELECT FROM instructores;
SELECT  FROM asignaciones;


-- Consulta: fichas con su programa
-- y cantidad de aprendices

SELECT
    fichas.numero_ficha,
    programas.nombre AS programa,
    COUNT(aprendices.id_aprendiz) AS cantidad_aprendices
FROM fichas
INNER JOIN programas
ON fichas.id_programa = programas.id_programa
LEFT JOIN aprendices
ON fichas.id_ficha = aprendices.id_ficha
GROUP BY fichas.id_ficha, fichas.numero_ficha, programas.nombre;
CONSTRAINT fk_programa FOREIGN KEY (id_programa) REFERENCES programas (id_programa),
CONSTRAINT chk_jornada FOREIGN KEY  (Id_jornada) REFERENCES jornadas (id_jornada)
CONSTRAINT chk_fechas FOREIGN KEY (id_fecha) REFERENCES fecahs (id_fecha)
);