# Almacén de datos hospitalarios en PostgreSQL

Base de datos con las altas y estancias hospitalarias de España en 2023 y
2024, por sexo, diagnóstico y provincia. Está diseñada como esquema estrella
para facilitar el análisis posterior.

## Modelo

![Esquema estrella](diagrama-estrella.png)

- **Hechos:** 56.700 filas con altas y estancias
- **Dimensiones:** año (2), sexo (3), diagnóstico (150) y lugar (63)

## Pasos

1. Ejecutar `01_crear.sql`
2. Importar los CSV de 2024 (separador `;`, con cabecera, UTF-8, sin la
   columna `anio`, que no viene en el archivo):
   `79516.csv` en `altas_bruto` y `79522.csv` en `estancias_bruto`
3. Marcar el año de esas filas:

   ```sql
   UPDATE altas_bruto     SET anio = 2024 WHERE anio IS NULL;
   UPDATE estancias_bruto SET anio = 2024 WHERE anio IS NULL;
   ```

4. Repetir los pasos 2 y 3 con 2023: `74901.csv` (altas) y `74907.csv`
   (estancias)
5. Ejecutar `02_dimensiones.sql`
6. Ejecutar `03_hechos.sql`
7. Comprobar un dato conocido con `comprobar-coruna.sql`
8. Ejecutar una a una las consultas de `04_calidad.sql`
9. Ejecutar una a una las consultas de `05_analisis.sql`

## Problemas resueltos

**1. Filas duplicadas en `altas_bruto`**

En `altas_bruto` había 56.700 filas de 2024 en lugar de 28.350: el mismo CSV entró dos veces, ya que importar añade filas a las que ya hay, y como la tabla en bruto no tiene clave primaria, PostgreSQL no avisó. Lo corregí con `DISTINCT`.

**2. Datos mezclados en `estancias_bruto`**

También había 56.700 filas, pero con datos de altas y de estancias mezclados, probablemente por importar allí los dos archivos. `DISTINCT` no servía porque las filas no eran iguales. Vacié la tabla y volví a importar el archivo correcto.

**3. Los CSV no indican el año**

Al añadir 2023, sus filas no se distinguían de las de 2024. Añadí la columna `anio` a las tablas en bruto y la incluí en el `JOIN`, para no unir las altas de un año con las estancias del otro.

**Comprobación:** cada tabla en bruto tiene 28.350 filas por año, y los datos de A Coruña coinciden con los del INE:

| Año | Altas | Estancias | Estancia media (días) |
|---|---|---|---|
| 2023 | 120.117 | 983.746 | 8,19 |
| 2024 | 121.675 | 980.536 | 8,06 |

## Control de calidad

Consultas en `04_calidad.sql`:

| Comprobación | Resultado |
|---|---|
| Hombres + mujeres = ambos sexos (total de España) | Diferencia máxima de 1 |
| Provincias = total de España | Diferencia máxima de 2 |
| Filas con más altas que estancias | Ninguna |
| Datos que faltan | 5,4 % de las filas cada año |

Las diferencias son compatibles con el redondeo de los datos publicados.

Entre los diagnósticos con más datos ausentes hay combinaciones que no
pueden darse, como embarazo en hombres o hiperplasia de próstata en mujeres.
Los he dejado como `NULL` y no como 0, porque el INE no publica esa cifra.

## Resultados (España, 2024)

Consultas en `05_analisis.sql`:

- **Más altas:** enfermedades digestivas (630.967), respiratorias (619.809)
  y circulatorias (599.636). Suman el 37 % del total.
- **Más días de ingreso:** los trastornos mentales son el 2,5 % de las altas,
  pero el 17,6 % de los días, con 55,4 días de media por alta.
- **Diferencia entre sexos:** 8,6 días por alta en hombres y 7,2 en mujeres.
  Sin embarazo y parto, las mujeres suben a 7,9: los partos explican cerca de
  la mitad de la diferencia.

Las cifras son ingresos, no personas: alguien puede ingresar varias veces.

## Próximos pasos

- Comparar Galicia con España
- Panel en Power BI

## Fuente

INE, Encuesta de Morbilidad Hospitalaria 2023 y 2024.
