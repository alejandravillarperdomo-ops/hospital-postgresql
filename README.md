# Almacén de datos hospitalarios en PostgreSQL

Base de datos con las altas y estancias hospitalarias de España en 2024,
por sexo, diagnóstico y provincia. Está diseñada como esquema estrella
para facilitar el análisis posterior.

## Modelo

![Esquema estrella](diagrama-estrella.png)

- **Hechos:** 28.350 filas con altas y estancias
- **Dimensiones:** año, sexo (3), diagnóstico (150) y lugar (63)

## Pasos

1. Ejecutar `01_crear.sql`
2. Importar los CSV del INE (separador `;`, con cabecera, UTF-8):
   `79516.csv` en `altas_bruto` y `79522.csv` en `estancias_bruto`
3. Ejecutar `02_dimensiones.sql`
4. Ejecutar `03_hechos.sql`
5. Comprobar un dato conocido con `comprobar-coruna.sql`

## Problemas resueltos

**1. Filas duplicadas en `altas_bruto`**

En `altas_bruto` había 56.700 filas en lugar de 28.350: el mismo CSV entró dos veces, ya que importar añade filas a las que ya hay, y como la tabla en bruto no tiene clave primaria, PostgreSQL no avisó. Lo corregí con `DISTINCT`.

**2. Datos mezclados en `estancias_bruto`**

También había 56.700 filas, pero con datos de altas y de estancias mezclados, probablemente por importar allí los dos archivos. `DISTINCT` no servía porque las filas no eran iguales. Vacié la tabla y volví a importar el archivo correcto.

**Comprobación:** las dos tablas quedaron con 28.350 filas, y los datos de A Coruña coinciden con los del INE (121.675 altas y 980.536 estancias).

## Próximos pasos

- Añadir los datos de 2023
- Control de calidad
- Análisis en SQL y panel en Power BI

## Fuente

INE, Encuesta de Morbilidad Hospitalaria 2024.
