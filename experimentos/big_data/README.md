# Experimentos Orientados a Big Data (Databricks / Apache Spark)

Esta carpeta reúne los artefactos experimentales orientados exclusivamente a la solución **Big Data** de **Cafetería Aurora**, ejecutados sobre **Databricks Free Edition** con **PySpark**, **Unity Catalog Volumes** y **Delta Lake**.

---

## Notebook de Experimentos Incluido

* **[`EXP-BD-1-5.ipynb`](./EXP-BD-1-5.ipynb):** Notebook ejecutable de **6 celdas** que implementa y mide en Databricks Serverless las 5 pruebas de rendimiento, almacenamiento, calidad, optimización de consultas y conciliación API/SQL.

---

## Detalle de las 5 Pruebas en `EXP-BD-1-5.ipynb`

| Código en notebook | Responsable | Enfoque experimental | Resultado verificado | Evidencia en GitHub |
| :--- | :--- | :--- | :--- | :--- |
| **`EXP-BD-01`** | Aranda Alvarado, Anderson | Escalabilidad de volumen (`1x` a `100x`, hasta `935,700` filas) | Latencia estable `< 1 s` (`0.7689 s` en `100x`; `1,216,900.5` filas/s) | [`E18_BD01_escalabilidad_1x_a_100x.png`](../../evidencias/04_experimentos_big_data/E18_BD01_escalabilidad_1x_a_100x.png) |
| **`EXP-BD-02`** | Becerra Chombo, Luis | Lectura `CSV (Volume)` vs. `Delta Bronze` vs. `Delta Gold` | Reducción de latencia de `64.4 %` (Bronze) y `67.6 %` (Gold) frente a CSV (`0.3481 s` vs. `1.0742 s`) | [`E19_BD02_CSV_vs_Delta_Bronze_Gold.png`](../../evidencias/04_experimentos_big_data/E19_BD02_CSV_vs_Delta_Bronze_Gold.png) |
| **`EXP-BD-03`** | Diaz Rossello, Ángel | Inyección de **60 defectos** controlados y limpieza PySpark | `60/60` defectos eliminados (`100 %`) en `2.6823 s`; ingresos exactos `S/ 131,572.50` | [`E20_BD03_4_defectos_eliminados_ingresos.png`](../../evidencias/04_experimentos_big_data/E20_BD03_4_defectos_eliminados_ingresos.png) |
| **`EXP-BD-04`** | Navarro Barrueto, Johann | Join sin optimizar vs. *Pruning* + *Pushdown* + *Broadcast* (`50x`) | Catalyst/AQE optimiza automáticamente tablas pequeñas (`0.8399 s` vs. `0.9532 s`) | [`E21_BD04_join_sin_optimizar_vs_optimizado.png`](../../evidencias/04_experimentos_big_data/E21_BD04_join_sin_optimizar_vs_optimizado.png) |
| **`EXP-BD-05`** | Soto Principe, Gerson | PySpark DataFrame API vs. Spark SQL + conciliación de 4 KPIs | DataFrame API `28.5 %` más rápida (`0.3595 s` vs. `0.5028 s`); diferencia `= 0` vs. SQL Server | [`E22_BD05_2_conciliacion_KPIs.png`](../../evidencias/04_experimentos_big_data/E22_BD05_2_conciliacion_KPIs.png) |

---

## Evidencias y Documentación Complementaria

* **Índice completo de capturas Big Data:** [`../../evidencias/04_experimentos_big_data/README.md`](../../evidencias/04_experimentos_big_data/README.md) (`9` capturas `E18` a `E22`).
* **Notebook principal de ingesta y Medallion:** [`../../databricks/01_Carga_Datos_Cafeteria 2026.ipynb`](../../databricks/01_Carga_Datos_Cafeteria%202026.ipynb).
* **Documentación del informe final:** Sección `6.3.2` y `Capítulo X` en [`../../docs/Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.docx`](../../docs/Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.docx).
