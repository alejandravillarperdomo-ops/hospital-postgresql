-- 05_analisis.sql
-- Análisis de altas y estancias hospitalarias

-- 1. ¿Qué grupos de enfermedades tienen más altas? (España, 2024)
SELECT d.nombre AS grupo, h.altas, h.estancias,
       ROUND(h.estancias::NUMERIC / h.altas, 1) AS dias_por_alta
FROM hechos_hospitalizacion AS h
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE h.anio = 2024
  AND l.ambito = 'pais'
  AND s.nombre LIKE 'Ambos%'
  AND d.nombre LIKE '__00%'
  AND d.nombre NOT LIKE '0000%'
ORDER BY h.altas DESC;

-- Resultado:
-- Más altas: digestivo (630.967), respiratorio (619.809) y circulatorio (599.636)
-- Más días por alta: trastornos mentales (55,4)
-- Mentales: son el 2,5 % de las altas, pero el 17,6 % de los días
-- Embarazo y parto: muchos ingresos y muy cortos
-- Los 20 grupos no incluyen 4.719 altas sin diagnóstico (117.592 días)
-- Con ellas, la suma coincide con el total de España (diferencia de 2 altas)

-- 2. ¿Influyen los partos en la diferencia entre sexos? (España, 2024)
SELECT d.nombre AS grupo, s.nombre AS sexo, h.altas, h.estancias,
       ROUND(h.estancias::NUMERIC / h.altas, 1) AS dias_por_alta
FROM hechos_hospitalizacion AS h
JOIN dim_sexo        AS s ON s.id_sexo = h.id_sexo
JOIN dim_lugar       AS l ON l.id_lugar = h.id_lugar
JOIN dim_diagnostico AS d ON d.id_diagnostico = h.id_diagnostico
WHERE h.anio = 2024
  AND l.ambito = 'pais'
  AND s.nombre NOT LIKE 'Ambos%'
  AND (d.nombre LIKE '0000%' OR d.nombre LIKE '1500%')
ORDER BY d.nombre, s.nombre;

-- Resultado:
-- Hombres: 8,6 días por alta
-- Mujeres, con embarazo y parto: 7,2
-- Mujeres, sin embarazo y parto: 7,9
-- Los partos son ingresos cortos (3 días) y bajan la media de las mujeres
-- Explican cerca de la mitad de la diferencia con los hombres
