--eliminemos el public
DROP SCHEMA PUBLIC;

-- creamos el esquema en nuestra base de datos domicilios 
CREATE SCHEMA IF NOT EXISTS estado_pedidos;


-- Crear la tabla de usuarios
CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    correo correo NOT NULL,
    celular celular_co,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    referido_por INTEGER,

    CONSTRAINT fk_referido FOREIGN KEY (referido_por)
    REFERENCES usuarios (id_usuario),

    CONSTRAINT fk_referido CHECK
    (referido_por IS NULL OR referido_por <> id_usuario)
);


-- Crear la tabla de direcciones
CREATE TABLE direcciones (
    id_direccion SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    barrio VARCHAR(80) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    indicaciones VARCHAR(200),
    es_principal BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_usuario_direccion FOREIGN KEY (id_usuario)
    REFERENCES usuarios (id_usuario),

    CONSTRAINT uq_direccion UNIQUE (id_direccion, id_usuario)
);


-- Solo una dirección principal por usuario
CREATE UNIQUE INDEX uq_direccion_principal
ON direcciones (id_usuario)
WHERE es_principal = TRUE;


-- Crear la tabla de restaurantes
CREATE TABLE restaurantes (
    id_restaurante SERIAL PRIMARY KEY,
    nit VARCHAR(20) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(80) NOT NULL
);


-- Crear la tabla de productos
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    id_restaurante INTEGER NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_restaurante FOREIGN KEY (id_restaurante)
    REFERENCES restaurantes (id_restaurante),

    CONSTRAINT fk_precio_producto CHECK (precio > 0)
);


-- Crear la tabla de repartidores
CREATE TABLE repartidores (
    id_repartidor SERIAL PRIMARY KEY,
    documento documento_co UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    celular celular_co,
    tipo_vehiculo VARCHAR(20) NOT NULL,

    CONSTRAINT fk_vehiculo CHECK
    (tipo_vehiculo IN ('bicicleta', 'moto', 'carro'))
);


-- Crear la tabla de pedidos
CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    id_restaurante INTEGER NOT NULL,
    id_direccion INTEGER NOT NULL,
    id_repartidor INTEGER,
    estado estado_pedido DEFAULT 'recibido',
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_entrega TIMESTAMP,

    CONSTRAINT fk_usuario_pedido FOREIGN KEY (id_usuario)
    REFERENCES usuarios (id_usuario),

    CONSTRAINT fk_restaurante_pedido FOREIGN KEY (id_restaurante)
    REFERENCES restaurantes (id_restaurante),

    CONSTRAINT fk_direccion_usuario FOREIGN KEY
    (id_direccion, id_usuario)
    REFERENCES direcciones (id_direccion, id_usuario),

    CONSTRAINT fk_repartidor FOREIGN KEY (id_repartidor)
    REFERENCES repartidores (id_repartidor),

    CONSTRAINT fk_repartidor CHECK
    (estado IN ('recibido', 'preparando') OR id_repartidor IS NOT NULL),

    CONSTRAINT fk_fecha_entrega CHECK
    (estado <> 'entregado' OR
    (fecha_entrega IS NOT NULL AND fecha_entrega > fecha_pedido))
);


-- Crear la tabla intermedia de detalle de pedidos
CREATE TABLE detalle_pedido (
    id_detalle SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL,
    id_producto INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_pedido FOREIGN KEY (id_pedido)
    REFERENCES pedidos (id_pedido),

    CONSTRAINT fk_producto FOREIGN KEY (id_producto)
    REFERENCES productos (id_producto),

    CONSTRAINT fk_cantidad CHECK (cantidad > 0),

    CONSTRAINT fk_precio_unitario CHECK (precio_unitario > 0),

    CONSTRAINT uq_producto_pedido UNIQUE (id_pedido, id_producto)
);


-- Crear la tabla de calificaciones
CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_pedido INTEGER UNIQUE NOT NULL,
    puntaje INTEGER NOT NULL,
    comentario VARCHAR(200),

    CONSTRAINT fk_pedido_calificacion FOREIGN KEY (id_pedido)
    REFERENCES pedidos (id_pedido),

    CONSTRAINT fk_puntaje CHECK (puntaje BETWEEN 1 AND 5)
);


-- Consultar lo que el cliente o usuario quiera
SELECT  FROM usuarios;
SELECT  FROM direcciones;s
SELECT  FROM restaurantes;
SELECT  FROM productos;
SELECT  FROM repartidores;
SELECT  FROM pedidos;
SELECT  FROM detalle_pedido;
SELECT  FROM calificaciones;


-- Consulta 1: total de cada pedido  con nombre del usuario y restaurante

SELECT
    pedidos.id_pedido,
    usuarios.nombre AS usuario,
    restaurantes.nombre AS restaurante,
    SUM(detalle_pedido.cantidad *
    detalle_pedido.precio_unitario) AS total_pedido
FROM pedidos
INNER JOIN usuarios
ON pedidos.id_usuario = usuarios.id_usuario
INNER JOIN restaurantes
ON pedidos.id_restaurante = restaurantes.id_restaurante
INNER JOIN detalle_pedido
ON pedidos.id_pedido = detalle_pedido.id_pedido
GROUP BY pedidos.id_pedido, usuarios.nombre, restaurantes.nombre;


-- Consulta 2: los 3 restaurantes con mejor puntaje promedio

SELECT
    restaurantes.nombre,
    AVG(calificaciones.puntaje) AS promedio
FROM restaurantes
INNER JOIN pedidos
ON restaurantes.id_restaurante = pedidos.id_restaurante
INNER JOIN calificaciones
ON pedidos.id_pedido = calificaciones.id_pedido
GROUP BY restaurantes.id_restaurante, restaurantes.nombre
ORDER BY promedio DESC
LIMIT 3;


-- Consulta 3: usuarios que han referido a otros

SELECT
    usuarios.nombre,
    COUNT(referidos.id_usuario) AS cantidad_referidos
FROM usuarios
INNER JOIN usuarios AS referidos
ON usuarios.id_usuario = referidos.referido_por
GROUP BY usuarios.id_usuario, usuarios.nombre;

CONSTRAINT fk_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios (id_usuario),
CONSTRAINT fk_restaurante FOREIGN KEY (id_restaurante) REFERENCES restaurantes (id_restaurante),
CONSTRAINT fk_direccion FOREIGN KEY (id_direccion, id_usuario) REFERENCES direcciones (id_direccion, id_usuario),
CONSTRAINT fk_repartidor FOREIGN KEY (id_repartidor) REFERENCES repartidores (id_repartidor),
CONSTRAINT fk_fecha_entrega  FOREIGN KEY ( id_feha_entrega) fechas entrgas REFERENCES (id_feha_entrega)
);