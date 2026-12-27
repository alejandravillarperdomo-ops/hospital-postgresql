-- 02_dimensiones.sql
-- Llena las dimensiones con los datos de altas_bruto

BEGIN;

-- 3. LLENAR LAS DIMENSIONES
INSERT INTO dim_tiempo (anio)
SELECT DISTINCT anio FROM altas_bruto ORDER BY anio;

INSERT INTO dim_sexo (nombre)
SELECT DISTINCT sexo FROM altas_bruto ORDER BY sexo;

INSERT INTO dim_diagnostico (nombre)
SELECT DISTINCT diagnostico FROM altas_bruto ORDER BY diagnostico;

INSERT INTO dim_lugar (nombre, ambito)
SELECT DISTINCT lugar,
    CASE
        WHEN lugar LIKE 'TOTAL NACIONAL%' THEN 'pais'
        WHEN lugar IN ('ANDALUCÍA', 'ARAGÓN', 'CANARIAS',
             'CASTILLA Y LEÓN', 'CASTILLA - LA MANCHA', 'CATALUÑA',
             'COMUNITAT VALENCIANA', 'EXTREMADURA', 'GALICIA', 'PAÍS VASCO')
             THEN 'comunidad'
        ELSE 'provincia'
    END
FROM altas_bruto
ORDER BY lugar;

COMMIT;