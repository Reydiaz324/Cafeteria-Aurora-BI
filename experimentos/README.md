# Experimentos del Proyecto — Cafetería Aurora

Esta carpeta reúne de forma independiente y organizada todos los scripts y notebooks de experimentación del proyecto, diferenciando explícitamente los experimentos orientados a **Business Intelligence (BI)** y los orientados a **Big Data (Databricks / Apache Spark)**.

---

## Estructura de carpetas

| Carpeta | Enfoque / Plataforma | Contenido | Evidencias visuales |
| :--- | :--- | :--- | :--- |
| [`bi/`](./bi/) | **Business Intelligence (BI)** · Microsoft SQL Server (`BD_Cafeteria` y `Cafeteria_DM`) | 7 scripts `.sql` (`EXP-BI-01` a `EXP-BI-05`) y guía paso a paso `README.txt` | [`../evidencias/02_experimentos_bi/`](../evidencias/02_experimentos_bi/) |
| [`big_data/`](./big_data/) | **Big Data** · Databricks Free Edition + Apache Spark (PySpark / Delta Lake) | Notebook ejecutable [`EXP-BD-1-5.ipynb`](./big_data/EXP-BD-1-5.ipynb) y documentación en [`big_data/README.md`](./big_data/README.md) | [`../evidencias/04_experimentos_big_data/`](../evidencias/04_experimentos_big_data/) |

> **Manual de replicación paso a paso:** Para reproducir ambas líneas experimentales desde cero, consulte [`../docs/03_Manual_Replicacion_Experimentos_Cafeteria_Aurora.docx`](../docs/03_Manual_Replicacion_Experimentos_Cafeteria_Aurora.docx).

---

## 1. Experimentos orientados a Business Intelligence (`experimentos/bi/`)

| Archivo | Experimento | Propósito de la prueba |
| :--- | :--- | :--- |
| [`EXP-BI-01-1.1_ETL_100K.sql`](./bi/EXP-BI-01-1.1_ETL_100K.sql) | `EXP-BI-01` (100K) | Evaluación del tiempo de carga ETL (`dbo.usp_ETL_CargaCompleta`) en escenario ampliado con 100,000 detalles adicionales (`109,357` registros). |
| [`EXP-BI-01-1.2_ETL_1M_acumulado.sql`](./bi/EXP-BI-01-1.2_ETL_1M_acumulado.sql) | `EXP-BI-01` (1M) | Evaluación acumulada del ETL tras añadir 1,000,000 de registros adicionales (`1,109,357` registros en `DETALLE_PEDIDO`). |
| [`EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql`](./bi/EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql) | `EXP-BI-01` (Memoria) | Monitoreo de consumo de memoria de SQL Server en paralelo durante la ejecución del ETL. |
| [`EXP-BI-02..sql`](./bi/EXP-BI-02..sql) | `EXP-BI-02` | Medición comparativa OLTP (`BD_Cafeteria`) vs. OLAP/Data Mart (`Cafeteria_DM`) con `STATISTICS IO, TIME`. |
| [`EXP-BI-03.sql`](./bi/EXP-BI-03.sql) | `EXP-BI-03` | Validación previa de volumen y ejecución controlada de `usp_ETL_CargaCompleta`. |
| [`EXP-BI-04.sql`](./bi/EXP-BI-04.sql) | `EXP-BI-04` | Evaluación del efecto de los índices (`IX_EXPBI04_FACT_ID_PEDIDO`) en el rendimiento analítico. |
| [`EXP-BI-05.sql`](./bi/EXP-BI-05.sql) | `EXP-BI-05` | Comparación de rendimiento entre consultas SQL no optimizadas y optimizadas sobre `Fact_Ventas`. |
| [`README.txt`](./bi/README.txt) | Guía BI | Manual introductorio con instrucciones paso a paso y resultados esperados en SSMS. |

---

## 2. Experimentos orientados a Big Data (`experimentos/big_data/`)

| Archivo | Pruebas incluidas | Propósito en Apache Spark |
| :--- | :--- | :--- |
| [`EXP-BD-1-5.ipynb`](./big_data/EXP-BD-1-5.ipynb) | `EXP-BD-01` a `EXP-BD-05` | Escalabilidad `1x` a `100x`; comparación `CSV` vs. `Delta Bronze` vs. `Delta Gold`; inyección de defectos controlados y validación de limpieza; Join sin optimizar vs. *Column Pruning* + *Filter Pushdown* + *Broadcast*; API DataFrame vs. Spark SQL y conciliación de KPIs. |
| [`README.md`](./big_data/README.md) | Documentación Big Data | Índice de pruebas, matriz de resultados y enlaces directos a las evidencias en Databricks. |
