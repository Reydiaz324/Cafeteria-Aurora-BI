# CAFETERÍA AURORA
## Guía sencilla para entender y ejecutar los experimentos

¡Bienvenido! Este repositorio contiene cinco pruebas realizadas para el proyecto Cafetería Aurora.

Esta guía está escrita para personas que recién están aprendiendo sobre bases de datos, SQL y Business Intelligence. No necesitas conocer todos los términos técnicos para entender de qué trata el proyecto. Puedes leer cada sección en orden.

---

## 1. ¿De qué trata este proyecto?

El proyecto utiliza dos bases de datos:

- **BD_Cafeteria (OLTP):** guarda la información del funcionamiento diario de la cafetería, como pedidos y sus detalles.
- **Cafeteria_DM (OLAP o Data Mart):** contiene información organizada para realizar consultas y analizar las ventas.

En palabras sencillas: una base guarda las operaciones del negocio y la otra permite analizar la información.

### ¿Qué es ETL?

ETL es un proceso que:
1. **Extrae** información de la base de datos original.
2. **Transforma** los datos para organizarlos.
3. **Carga** los datos en el Data Mart.

En este proyecto, el procedimiento que realiza la carga se llama `dbo.usp_ETL_CargaCompleta`.

---

## 2. ¿Qué necesito para trabajar con este proyecto?

Antes de ejecutar los archivos, necesitas:

1. Tener instalado **Microsoft SQL Server**.
2. Tener instalado **SQL Server Management Studio (SSMS)**.
3. Contar con las bases de datos `BD_Cafeteria` y `Cafeteria_DM`.
4. Tener creado el procedimiento `dbo.usp_ETL_CargaCompleta` en `Cafeteria_DM` para las pruebas que utilizan ETL.

**Importante:** si no tienes estas bases de datos o sus tablas, los scripts no podrán ejecutarse correctamente. Este repositorio contiene los scripts de los experimentos; no significa que incluya automáticamente toda la base de datos.

---

## 3. ¿Cómo ejecuto un archivo SQL?

Sigue estos pasos básicos:

1. Abre SQL Server Management Studio.
2. Conéctate a tu servidor de SQL Server.
3. Abre el archivo `.sql` que deseas ejecutar.
4. Lee los comentarios que aparecen al inicio del archivo.
5. Comprueba que el nombre de la base de datos sea el correcto.
6. Presiona **Ejecutar** o la tecla `F5`.
7. Revisa las pestañas **Resultados** y **Mensajes** para comprobar qué ocurrió.

No ejecutes todos los archivos a la vez. Cada experimento tiene un propósito y sus propias instrucciones.

---

# 4. Experimentos realizados

## EXP-BI-01. ¿Cuánto tarda el proceso ETL cuando hay más datos?

**¿Qué queremos comprobar?**

Queremos saber cuánto tiempo necesita SQL Server para copiar los datos de los pedidos al Data Mart cuando aumenta la cantidad de información.

**Archivos incluidos:**

- `EXP-BI-01-1.1_ETL_100K.sql`: mide el proceso con 109 357 detalles de pedidos.
- `EXP-BI-01-1.2_ETL_1M_acumulado.sql`: mide el proceso con 1 109 357 detalles de pedidos.
- `EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql`: toma muestras de la memoria utilizada por el proceso de SQL Server durante la prueba.

**Resultados registrados:**

- Escenario de 100K adicionales: 109 357 registros en total.
- Escenario acumulado de 1M adicionales: 1 109 357 registros en total.
- Se comprobó que la cantidad de registros del origen y del Data Mart coincidiera.

**Cuidado:** los escenarios son acumulativos. El segundo escenario se construyó agregando un millón de detalles al escenario anterior. Por eso el total es 1 109 357 y no exactamente un millón.

**No vuelvas a ejecutar scripts de ampliación de datos sobre la base actual.** Podrías insertar registros adicionales. Los archivos de medición no necesitan volver a generar esos datos.

## EXP-BI-02. ¿Es más rápida la consulta en OLTP o en OLAP?

**¿Qué queremos comprobar?**

Comparamos una consulta equivalente en las dos bases de datos para observar cuánto tarda en obtener información de ventas.

**Configuración:**

- Se trabajó con 1 109 357 registros.
- Se realizaron 30 mediciones en cada base de datos.

**Resultados registrados:**

- Promedio OLTP: 35.597 milisegundos.
- Promedio OLAP: 36.838 milisegundos.
- Los registros, las unidades y el monto coincidieron.

**¿Qué significa?**

En esta prueba específica, la consulta en OLTP tardó un poco menos. Esto no significa que OLTP siempre sea más rápido; solo describe lo que ocurrió con esta consulta y en las condiciones de la prueba.

## EXP-BI-03. ¿Cómo se comporta el proceso ETL con un volumen grande?

**¿Qué queremos comprobar?**

Medimos cuánto tarda el proceso ETL y cuántos registros puede procesar por segundo.

**Archivo:**

- `EXP-BI-03_Escalabilidad_ETL.sql`

**Resultados de una ejecución registrada:**

- Registros de origen: 1 109 357.
- Registros cargados en el Data Mart: 1 109 357.
- Tiempo: 9.377 segundos.
- Velocidad: 118 306.17 registros por segundo.
- Monto total: S/ 1 563 738.00.
- Validación: origen y destino coinciden.

Los tiempos pueden cambiar si se vuelve a ejecutar la prueba, porque el servidor puede tener distinta carga o información ya guardada temporalmente en memoria.

## EXP-BI-04. ¿Los índices ayudan a consultar los datos?

**¿Qué es un índice?**

Un índice funciona de manera parecida al índice de un libro: ayuda a encontrar información sin tener que revisar todos los datos de la misma forma.

**¿Qué hicimos?**

Creamos índices no agrupados para apoyar las consultas relacionadas con los pedidos:

- En OLTP: `IX_EXPBI04_DETALLE_ID_PEDIDO`.
- En OLAP: `IX_EXPBI04_FACT_ID_PEDIDO`.

Después comparamos los tiempos antes y después de crear los índices y verificamos los resultados.

**¿Qué debemos tener en cuenta?**

El beneficio de un índice depende de la consulta y de los datos. No todas las consultas mejoran necesariamente de la misma manera.

## EXP-BI-05. ¿La forma de escribir una consulta SQL influye en su tiempo?

**¿Qué queremos comprobar?**

Comparamos dos consultas que buscan el mismo pedido en la tabla `Fact_Ventas`:

- Una utiliza directamente la columna `id_pedido_original`.
- La otra utiliza la función `ISNULL()` sobre esa columna.

Cada consulta se ejecutó 30 veces.

**Resultados registrados:**

- Consulta con filtro directo: 171.2146 milisegundos de promedio.
- Consulta con `ISNULL()`: 207.4960 milisegundos de promedio.
- Reducción observada del tiempo promedio: 17.49 %.
- Ambas consultas devolvieron 3 registros, 3 unidades y S/ 27.50.
- Los dos planes de ejecución mostraron `Index Seek`, es decir, ambos utilizaron una búsqueda mediante el índice.

**¿Qué significa?**

En esta prueba, la consulta con filtro directo fue más rápida. No debemos decir que la otra consulta dejó de utilizar el índice, porque el plan de ejecución mostró que ambas utilizaron `Index Seek`.

---

## 5. Palabras que encontrarás en los experimentos

| Palabra | Explicación sencilla |
|---|---|
| SQL | Lenguaje utilizado para consultar y trabajar con bases de datos. |
| OLTP | Base de datos que registra las operaciones diarias del negocio. |
| OLAP | Base de datos organizada para analizar información. |
| Data Mart | Base de datos preparada para consultas y análisis de un área o negocio. |
| ETL | Proceso para extraer, transformar y cargar datos. |
| Registro | Una fila de una tabla. |
| Índice | Estructura que ayuda a encontrar datos más rápidamente. |
| Latencia | Tiempo que tarda una consulta o proceso en responder. |
| Throughput | Cantidad de registros procesados en un segundo. |
| Lecturas lógicas | Páginas de datos que SQL Server consulta desde la memoria. |
| Evidencia | Captura o resultado que demuestra que una prueba se realizó. |
| Plan de ejecución | Información que muestra cómo SQL Server ejecuta una consulta. |
| Index Seek | Operación que busca valores mediante un índice. |
| Index Scan | Operación que recorre las entradas de un índice. |

---

## 6. ¿Qué contiene cada carpeta de experimento?

Se recomienda organizar cada experimento de esta manera:

```text
Experimentos/
|
|-- EXP-BI-01/
|   |-- Scripts/
|   |-- Evidencias/
|   `-- Informe/
|
|-- EXP-BI-02/
|   |-- Scripts/
|   |-- Evidencias/
|   `-- Informe/
|
|-- EXP-BI-03/
|   |-- Scripts/
|   |-- Evidencias/
|   `-- Informe/
|
|-- EXP-BI-04/
|   |-- Scripts/
|   |-- Evidencias/
|   `-- Informe/
|
`-- EXP-BI-05/
    |-- Scripts/
    |-- Evidencias/
    `-- Informe/
```

- **Scripts:** archivos SQL utilizados para realizar la prueba.
- **Evidencias:** capturas de pantalla de los resultados en SSMS.
- **Informe:** documento Word que explica el procedimiento y los resultados.

Los nombres de los archivos pueden variar según cómo se hayan guardado en el repositorio.

---

## 7. Recomendaciones importantes

- Lee el objetivo de cada experimento antes de ejecutar su script.
- Comprueba que estás conectado al servidor correcto.
- No ejecutes scripts de generación de datos acumulativos sobre la base actual.
- Conserva las capturas de pantalla de los resultados.
- No inventes resultados si una consulta no se ejecutó.
- Los tiempos pueden cambiar entre ejecuciones.
- Si un indicador no fue calculado, escribe **“No medido”**.
- Para repetir pruebas de generación de grandes volúmenes, utiliza una copia o un entorno de pruebas independiente.

---

## 8. Resultado general del proyecto

Se realizaron cinco experimentos para estudiar el proceso ETL, comparar las bases OLTP y OLAP, evaluar el comportamiento con grandes cantidades de datos, revisar el uso de índices y comparar distintas formas de escribir consultas SQL.

El propósito es comprender cómo se almacenan, cargan, consultan y analizan los datos de Cafetería Aurora, utilizando resultados obtenidos en SQL Server.

**Fin de la guía.**
