-- Script completo para configurar la base de datos periodic_table
-- Ejecutar con: psql --username=freecodecamp --dbname=periodic_table < periodic_table.sql

-- Eliminar tablas existentes si hay problemas de estructura
DROP TABLE IF EXISTS properties CASCADE;
DROP TABLE IF EXISTS elements CASCADE;
DROP TABLE IF EXISTS types CASCADE;

-- Crear tabla de tipos
CREATE TABLE types(
  type_id INT NOT NULL PRIMARY KEY,
  type VARCHAR(30) NOT NULL
);

-- Crear tabla de elementos
CREATE TABLE elements(
  atomic_number INT NOT NULL PRIMARY KEY,
  symbol VARCHAR(2) NOT NULL UNIQUE,
  name VARCHAR(40) NOT NULL UNIQUE
);

-- Crear tabla de propiedades
CREATE TABLE properties(
  atomic_number INT NOT NULL PRIMARY KEY,
  atomic_mass DECIMAL NOT NULL,
  melting_point_celsius DECIMAL NOT NULL,
  boiling_point_celsius DECIMAL NOT NULL,
  type_id INT NOT NULL
);

-- Establecer foreign keys
ALTER TABLE properties 
ADD FOREIGN KEY (atomic_number) REFERENCES elements(atomic_number);

ALTER TABLE properties 
ADD FOREIGN KEY (type_id) REFERENCES types(type_id);

-- Insertar tipos de elementos
INSERT INTO types(type_id, type) VALUES
(1, 'metal'),
(2, 'metalloid'),
(3, 'nonmetal');

-- Insertar elementos básicos (los primeros 10)
INSERT INTO elements(atomic_number, symbol, name) VALUES
(1, 'H', 'Hydrogen'),
(2, 'He', 'Helium'),
(3, 'Li', 'Lithium'),
(4, 'Be', 'Beryllium'),
(5, 'B', 'Boron'),
(6, 'C', 'Carbon'),
(7, 'N', 'Nitrogen'),
(8, 'O', 'Oxygen'),
(9, 'F', 'Fluorine'),
(10, 'Ne', 'Neon');

-- Insertar propiedades de cada elemento
INSERT INTO properties(atomic_number, atomic_mass, melting_point_celsius, boiling_point_celsius, type_id) VALUES
(1, 1.008, -259.1, -252.9, 3),      -- Hydrogen (nonmetal)
(2, 4.0026, -272.2, -269.0, 3),     -- Helium (nonmetal)
(3, 6.94, 180.54, 1342, 1),         -- Lithium (metal)
(4, 9.0122, 1287, 2470, 1),         -- Beryllium (metal)
(5, 10.81, 2075, 4000, 2),          -- Boron (metalloid)
(6, 12.011, 3550, 4027, 3),         -- Carbon (nonmetal)
(7, 14.007, -210.1, -195.8, 3),     -- Nitrogen (nonmetal)
(8, 15.999, -218, -183, 3),         -- Oxygen (nonmetal)
(9, 18.998, -220, -188.1, 3),       -- Fluorine (nonmetal)
(10, 20.18, -248.6, -246.1, 3);     -- Neon (nonmetal)

-- Verificar que todo se insertó correctamente
SELECT 'Elementos insertados:' as info;
SELECT COUNT(*) as total_elements FROM elements;

SELECT 'Propiedades insertadas:' as info;
SELECT COUNT(*) as total_properties FROM properties;

SELECT 'Tipos insertados:' as info;  
SELECT COUNT(*) as total_types FROM types;

-- Mostrar algunos datos de prueba
SELECT 'Datos de prueba - JOIN completo:' as info;
SELECT 
  e.atomic_number,
  e.symbol,
  e.name,
  p.atomic_mass,
  p.melting_point_celsius,
  p.boiling_point_celsius,
  t.type
FROM elements e
JOIN properties p ON e.atomic_number = p.atomic_number
JOIN types t ON p.type_id = t.type_id
WHERE e.atomic_number <= 5
ORDER BY e.atomic_number;