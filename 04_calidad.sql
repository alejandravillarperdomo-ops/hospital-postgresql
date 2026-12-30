-- 04_calidad.sql
-- Control de calidad: solo consulta

-- 1. ¿Hombres + Mujeres = Ambos sexos? (total de España)
SELECT h.anio, s.nombre, h.altas, h.estancias
FROM hechos_hospitalizacion AS h
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE l.ambito = 'pais'
  AND d.nombre LIKE '0000%'
ORDER BY h.anio, s.nombre;

-- 2. ¿Las provincias suman lo mismo que España?
SELECT h.anio, l.ambito, SUM(h.altas) AS altas, SUM(h.estancias) AS estancias
FROM hechos_hospitalizacion AS h
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE l.ambito IN ('pais', 'provincia')
  AND s.nombre LIKE 'Ambos%'
  AND d.nombre LIKE '0000%'
GROUP BY h.anio, l.ambito
ORDER BY h.anio, l.ambito;

-- 3. ¿Faltan datos?
SELECT anio, COUNT(*) AS filas, COUNT(altas) AS con_altas, COUNT(estancias) AS con_estancias
FROM hechos_hospitalizacion
GROUP BY anio
ORDER BY anio;

-- 4. ¿Hay más altas que estancias? 
SELECT anio, COUNT(*) AS filas_raras
FROM hechos_hospitalizacion
WHERE estancias < altas
GROUP BY anio;

-- 5. ¿En qué diagnósticos faltan más datos?
SELECT d.nombre AS diagnostico, s.nombre AS sexo, COUNT(*) AS faltan
FROM hechos_hospitalizacion AS h
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
WHERE h.altas IS NULL
GROUP BY d.nombre, s.nombre
ORDER BY faltan DESC;