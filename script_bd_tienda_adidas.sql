CREATE DATABASE IF NOT EXISTS tienda_adidas;
USE tienda_adidas;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS usuario;

-- Tabla USUARIO
CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nombre_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    ciudad VARCHAR(50),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla PRODUCTO
CREATE TABLE producto (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    categoria VARCHAR(50),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertar datos de ejemplo
INSERT INTO producto (nombre, descripcion, precio, stock, categoria) VALUES
('Ultraboost 22', 'Zapatillas running con tecnología Boost', 450000.00, 15, 'Calzado'),
('Forum Low', 'Zapatillas casual estilo retro', 320000.00, 20, 'Calzado'),
('Camiseta Entrenamiento', 'Camiseta transpirable para gym', 120000.00, 30, 'Ropa'),
('Gorra Adidas', 'Gorra deportiva unisex', 89000.00, 50, 'Accesorios'),
('Pantaloneta Training', 'Pantaloneta para entrenamiento', 95000.00, 25, 'Ropa');

SET FOREIGN_KEY_CHECKS = 1;
