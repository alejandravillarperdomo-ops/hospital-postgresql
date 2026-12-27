-- comprobar-coruna.sql
-- Compara A Coruña con los datos publicados por el INE
SELECT h.anio, l.nombre AS lugar, h.altas, h.estancias,
       ROUND(h.estancias::NUMERIC / h.altas, 2) AS estancia_media
FROM hechos_hospitalizacion AS h
INNER JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
INNER JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
INNER JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE l.nombre LIKE 'Coruña%'
  AND s.nombre LIKE 'Ambos%'
  AND d.nombre LIKE '0000%'
ORDER BY h.anio;