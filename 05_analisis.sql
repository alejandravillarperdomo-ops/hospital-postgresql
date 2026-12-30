SELECT d.nombre, h.altas, h.estancias
FROM hechos_hospitalizacion AS h
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE h.anio = 2024
  AND l.ambito = 'pais'
  AND s.nombre LIKE 'Ambos%'
  AND d.nombre NOT LIKE '0%'
  AND d.nombre NOT LIKE '1%'
ORDER BY d.nombre;