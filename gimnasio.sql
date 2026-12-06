--eliminamos el public
DROP SCHEMA PUBLIC;

-- Creamos el esquema para el gimnasio popayan
CREATE SCHEMA IF NOT EXISTS Gimnasio;

-- Crear la tabla de planes
CREATE TABLE planes (
    id_plan SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    precio_mensual NUMERIC(10,2) CHECK (precio_mensual > 0),
    duracion_meses INTEGER CHECK (duracion_meses BETWEEN 1 AND 12)
);


-- Crear la tabla de afiliados
CREATE TABLE afiliados (
    id_afiliado SERIAL PRIMARY KEY,
    documento VARCHAR(20) UNIQUE NOT NULL,
    nombre_completo VARCHAR(100) NOT NULL,
    celular celular_co,
    fecha_inscripcion DATE DEFAULT CURRENT_DATE,
    estado VARCHAR(15) DEFAULT 'activo'
        CHECK (estado IN ('activo', 'suspendido', 'retirado')),
    id_plan INTEGER NOT NULL,
    FOREIGN KEY (id_plan) REFERENCES planes(id_plan)
);
-- mesualidad y planes 
INSERT INTO planes (nombre, precio_mensual, duracion_meses)
VALUES
('Mensual', 60000, 1),
('Trimestral', 50000, 3),
('Estudiante', 40000, 6);
--registrar afiliados gimnasio 
INSERT INTO afiliados
(documento, nombre_completo, celular, id_plan)
VALUES
('10610001', 'Carlos Perez', '3124567890', 1),
('10610002', 'Maria Lopez', '3156789012', 2),
('10610003', 'Andres Gomez', '3204567891', 1),
('10610004', 'Laura Ramirez', '3109876543', 3);

--consultar planes 
select from afiliados;
select from planes;
-- ver afiliado junto con su plan de gimnsaio 

SELECT
    afiliados.documento,
    afiliados.nombre_completo,
    afiliados.celular,
    afiliados.fecha_inscripcion,
    afiliados.estado,
    planes.nombre AS plan
FROM afiliados
INNER JOIN planes
ON afiliados.id_plan = planes.id_plan;
 CONSTRAINT fk_plan FOREIGN KEY (id_plan) REFERENCES planes (id_plan),
    CONSTRAINT chk_estado CHECK (estado IN ('activo', 'suspendido', 'retirado'))
);



