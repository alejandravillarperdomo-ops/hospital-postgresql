SELECT l.nombre AS lugar, s.nombre AS sexo, d.nombre AS diagnostico,
       h.altas, h.estancias,
       ROUND(h.estancias::NUMERIC / h.altas, 2) AS estancia_media
FROM hechos_hospitalizacion AS h
INNER JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
INNER JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
INNER JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE l.nombre ILIKE '%coruña%'
  AND h.altas > 0
ORDER BY h.altas DESC
LIMIT 1;