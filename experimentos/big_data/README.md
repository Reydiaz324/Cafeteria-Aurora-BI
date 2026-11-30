# Experimentos Orientados a Big Data (Databricks / Apache Spark)

Esta carpeta reúne los artefactos experimentales orientados exclusivamente a la solución **Big Data** de **Cafetería Aurora**, ejecutados sobre **Databricks Free Edition** con **PySpark**, **Unity Catalog Volumes** y **Delta Lake**.

---

## Notebook de Experimentos Incluido

* **[`EXP-BD-1-5.ipynb`](./EXP-BD-1-5.ipynb):** Notebook ejecutable de **6 celdas** que implementa y mide en Databricks Serverless las 5 pruebas de rendimiento, almacenamiento, calidad, optimización de consultas y conciliación API/SQL.

---

## Detalle de las 5 Pruebas en `EXP-BD-1-5.ipynb`

| Código en notebook | Enfoque experimental | Qué evalúa en Apache Spark |
| :--- | :--- | :--- |
| **`EXP-BD-01`** | Escalabilidad de volumen | Escalamiento progresivo (`1x`, `10x`, `50x`, `100x`) midiendo tiempo y caudal de procesamiento en PySpark. |
| **`EXP-BD-02`** | Formato de persistencia | Comparación de lectura y rendimiento entre `CSV (Volume)` vs. `Delta Bronze` vs. `Delta Gold`. |
| **`EXP-BD-03`** | Calidad y saneamiento de datos | Inyección de defectos controlados (nulos, negativos, huérfanos, duplicados) y validación de reglas de limpieza PySpark. |
| **`EXP-BD-04`** | Optimización de Joins y lectura | Join completo sin optimizar frente a *Column Pruning* + *Filter Pushdown* + *Broadcast Join*. |
| **`EXP-BD-05`** | PySpark DataFrame API vs. Spark SQL | Comparación de rendimiento entre API DataFrame y Spark SQL más la conciliación de los 4 KPIs base. |

---

## Evidencias y Documentación Complementaria

* **Capturas de experimentos Big Data:** [`../../evidencias/04_experimentos_big_data/`](../../evidencias/04_experimentos_big_data/) (incluye la tabla consolidada [`BD_resumen_consolidado_BD01_a_BD05.png`](../../evidencias/04_experimentos_big_data/BD_resumen_consolidado_BD01_a_BD05.png)).
* **Notebook principal de ingesta y Medallion:** [`../../databricks/01_Carga_Datos_Cafeteria 2026.ipynb`](../../databricks/01_Carga_Datos_Cafeteria%202026.ipynb).
* **Manual de replicación paso a paso:** [`../../docs/03_Manual_Replicacion_Experimentos_Cafeteria_Aurora.docx`](../../docs/03_Manual_Replicacion_Experimentos_Cafeteria_Aurora.docx).
