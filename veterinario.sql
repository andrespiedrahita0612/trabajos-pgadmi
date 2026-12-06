
-- eliminamos el public
DROP SCHEMA PUBLIC 
-- CREAMOS EL ESQUEMA EN NUESTRA BASE DE DATOS DE CITAS 
CREATE SCHEMA IF NOT EXISTS estado_cita ;
--programada', 'atendida', 'cancelada', 'no asistió


-- Crear la tabla de propietarios
CREATE TABLE propietarios (
    id_propietario SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    celular celular_co,
    correo correo NOT NULL
);


-- Crear la tabla de mascotas
CREATE TABLE mascotas (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especie VARCHAR(20) NOT NULL,
    raza VARCHAR(50),
    fecha_nacimiento DATE NOT NULL,
    peso NUMERIC(6,2) NOT NULL,
    id_propietario INTEGER NOT NULL,

    CONSTRAINT fk_propietario FOREIGN KEY (id_propietario)
    REFERENCES propietarios (id_propietario),

    CONSTRAINT chk_especie CHECK
    (especie IN ('perro', 'gato', 'ave', 'roedor', 'otro')),

    CONSTRAINT chk_peso CHECK (peso > 0),

    CONSTRAINT chk_nacimiento CHECK
    (fecha_nacimiento <= CURRENT_DATE)
);


-- Crear la tabla de veterinarios
CREATE TABLE veterinarios (
    id_veterinario SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    tarjeta_profesional VARCHAR(30) UNIQUE NOT NULL,
    celular celular_co,
    correo correo NOT NULL
);


-- Crear la tabla de especialidades
CREATE TABLE especialidades (
    id_especialidad SERIAL PRIMARY KEY,
    nombre VARCHAR(80) UNIQUE NOT NULL
);


-- Crear la tabla intermedia de veterinarios y especialidades
CREATE TABLE veterinario_especialidad (
    id_veterinario INTEGER NOT NULL,
    id_especialidad INTEGER NOT NULL,

    CONSTRAINT fk_veterinario FOREIGN KEY (id_veterinario)
    REFERENCES veterinarios (id_veterinario),

    CONSTRAINT fk_especialidad FOREIGN KEY (id_especialidad)
    REFERENCES especialidades (id_especialidad),

    CONSTRAINT pk_vet_especialidad PRIMARY KEY
    (id_veterinario, id_especialidad)
);


-- Crear la tabla de citas
CREATE TABLE citas (
    id_cita SERIAL PRIMARY KEY,
    id_mascota INTEGER NOT NULL,
    id_veterinario INTEGER NOT NULL,
    fecha_hora TIMESTAMP NOT NULL,
    motivo VARCHAR(200) NOT NULL,
    costo NUMERIC(10,2) NOT NULL,
    estado estado_cita DEFAULT 'programada',

    CONSTRAINT fk_mascota FOREIGN KEY (id_mascota)
    REFERENCES mascotas (id_mascota),

    CONSTRAINT fk_veterinario_cita FOREIGN KEY (id_veterinario)
    REFERENCES veterinarios (id_veterinario),

    CONSTRAINT chk_costo CHECK (costo >= 0),

    CONSTRAINT uq_cita UNIQUE (id_veterinario, fecha_hora)
);


-- Crear la tabla de medicamentos
CREATE TABLE medicamentos (
    id_medicamento SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);


-- Crear la tabla intermedia de formulas
CREATE TABLE formulas (
    id_formula SERIAL PRIMARY KEY,
    id_cita INTEGER NOT NULL,
    id_medicamento INTEGER NOT NULL,
    dosis VARCHAR(100) NOT NULL,
    dias_tratamiento INTEGER NOT NULL,

    CONSTRAINT fk_cita FOREIGN KEY (id_cita)
    REFERENCES citas (id_cita),

    CONSTRAINT fk_medicamento FOREIGN KEY (id_medicamento)
    REFERENCES medicamentos (id_medicamento),

    CONSTRAINT chk_dias CHECK
    (dias_tratamiento BETWEEN 1 AND 90),

    CONSTRAINT uq_formula UNIQUE (id_cita, id_medicamento)
);


-- cramos lista de utilidades para selecionar que desea el cliente 
SELECT FROM propietarios;
SELECT FROM mascotas;
SELECT FROM veterinarios;
SELECT FROM especialidades;
SELECT FROM citas;
SELECT FROM medicamentos;


-- Consulta 1: historial de citas de una mascota
-- con el nombre del veterinario

SELECT
    mascotas.nombre AS mascota,
    veterinarios.nombre AS veterinario,
    citas.fecha_hora,
    citas.motivo,
    citas.costo,
    citas.estado
FROM citas
INNER JOIN mascotas
ON citas.id_mascota = mascotas.id_mascota
INNER JOIN veterinarios
ON citas.id_veterinario = veterinarios.id_veterinario
ORDER BY citas.fecha_hora DESC;


-- Consulta 2: medicamentos formulados en citas atendidas
-- y cantidad de veces formulados

SELECT
    medicamentos.nombre AS medicamento,
    COUNT(formulas.id_formula) AS veces_formulado
FROM formulas
INNER JOIN medicamentos
ON formulas.id_medicamento = medicamentos.id_medicamento
INNER JOIN citas
ON formulas.id_cita = citas.id_cita
WHERE citas.estado = 'atendida'
GROUP BY medicamentos.id_medicamento, medicamentos.nombre;


-- Consulta 3: veterinarios con más de una especialidad

SELECT
    veterinarios.nombre,
    COUNT(veterinario_especialidad.id_especialidad) AS cantidad_especialidades
FROM veterinarios
INNER JOIN veterinario_especialidad
ON veterinarios.id_veterinario =
veterinario_especialidad.id_veterinario
GROUP BY veterinarios.id_veterinario, veterinarios.nombre
HAVING COUNT(veterinario_especialidad.id_especialidad) > 1;
CONSTRAINT fk_propietario FOREIGN KEY (id_propietario) REFERENCES propietarios (id_propietario),
CONSTRAINT fk_especie FOREIGN KEY (id_especie) REFERENCES especies (id_especie)
CONSTRAINT fk_peso FOREIGN KEY (id_peso ) REFERENCES peso (id_peso)
CONSTRAINT fk_nacimiento FOREIGN KEY (id_naciemiento) REFERENCES nacimientos (id_nacimiento)
);
