-- 03_hechos.sql
-- Une altas y estancias y llena la tabla de hechos

BEGIN;

-- 4. LLENAR LOS HECHOS
INSERT INTO hechos_hospitalizacion
SELECT
    a.anio,
    s.id_sexo,
    d.id_diagnostico,
    l.id_lugar,
    REPLACE(NULLIF(a.total, '..'), '.', '')::INTEGER,
    REPLACE(NULLIF(e.total, '..'), '.', '')::INTEGER
FROM altas_bruto AS a
INNER JOIN estancias_bruto AS e
    ON  a.sexo = e.sexo
    AND a.diagnostico = e.diagnostico
    AND a.lugar = e.lugar
	AND a.anio = e.anio
INNER JOIN dim_sexo        AS s ON s.nombre = a.sexo
INNER JOIN dim_diagnostico AS d ON d.nombre = a.diagnostico
INNER JOIN dim_lugar       AS l ON l.nombre = a.lugar;

COMMIT;

-- 5. COMPROBAR
SELECT 'dim_tiempo' AS tabla, COUNT(*) AS filas FROM dim_tiempo
UNION ALL SELECT 'dim_sexo', COUNT(*) FROM dim_sexo
UNION ALL SELECT 'dim_diagnostico', COUNT(*) FROM dim_diagnostico
UNION ALL SELECT 'dim_lugar', COUNT(*) FROM dim_lugar
UNION ALL SELECT 'hechos_hospitalizacion', COUNT(*) FROM hechos_hospitalizacion;