

-- 01_crear.sql
-- Crea las tablas vacías del esquema estrella
-- Fuente: INE, Encuesta de Morbilidad Hospitalaria 2024

BEGIN;

-- Tablas en bruto: los CSV del INE tal como llegan
CREATE TABLE IF NOT EXISTS altas_bruto (
        sexo TEXT, diagnostico TEXT, lugar TEXT, total TEXT, anio INTEGER
);

CREATE TABLE IF NOT EXISTS estancias_bruto (
        sexo TEXT, diagnostico TEXT, lugar TEXT, total TEXT, anio INTEGER
);

-- A. Borrar la estrella anterior
DROP TABLE IF EXISTS hechos_hospitalizacion, dim_tiempo, dim_sexo, dim_diagnostico, dim_lugar;

-- B. Dimensiones
CREATE TABLE dim_tiempo (
    anio INTEGER PRIMARY KEY
);

CREATE TABLE dim_sexo (
    id_sexo INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE
);

CREATE TABLE dim_diagnostico (
    id_diagnostico INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre         TEXT NOT NULL UNIQUE
);

CREATE TABLE dim_lugar (
    id_lugar INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre   TEXT NOT NULL UNIQUE,
    ambito   TEXT NOT NULL CHECK (ambito IN ('pais', 'comunidad', 'provincia'))
);

-- C. Hechos
CREATE TABLE hechos_hospitalizacion (
    anio           INTEGER NOT NULL REFERENCES dim_tiempo,
    id_sexo        INTEGER NOT NULL REFERENCES dim_sexo,
    id_diagnostico INTEGER NOT NULL REFERENCES dim_diagnostico,
    id_lugar       INTEGER NOT NULL REFERENCES dim_lugar,
    altas          INTEGER CHECK (altas >= 0),
    estancias      INTEGER CHECK (estancias >= 0),
    PRIMARY KEY (anio, id_sexo, id_diagnostico, id_lugar)
);
COMMIT;