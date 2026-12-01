# Experimentos del Proyecto — Cafetería Aurora

Esta carpeta reúne de forma independiente y organizada todos los scripts de ampliación, consultas de evaluación y notebooks de experimentación del proyecto, diferenciando explícitamente los experimentos orientados a **Business Intelligence (BI)** y los orientados a **Big Data (Databricks / Apache Spark)**.

---

## Estructura de carpetas

| Carpeta | Enfoque / Plataforma | Contenido | Evidencias visuales |
| :--- | :--- | :--- | :--- |
| [`bi/`](./bi/) | **Business Intelligence (BI)** · Microsoft SQL Server (`BD_Cafeteria` y `Cafeteria_DM`) | 2 scripts de ampliación (`100K` y `1M`), 7 scripts de evaluación (`EXP-BI-01` a `EXP-BI-05`) y guía `README.txt` | [`../evidencias/02_experimentos_bi/`](../evidencias/02_experimentos_bi/) |
| [`big_data/`](./big_data/) | **Big Data** · Databricks Free Edition + Apache Spark (PySpark / Delta Lake) | Notebook ejecutable [`EXP-BD-1-5.ipynb`](./big_data/EXP-BD-1-5.ipynb) y documentación en [`big_data/README.md`](./big_data/README.md) | [`../evidencias/04_experimentos_big_data/`](../evidencias/04_experimentos_big_data/) |

> **Documentación de respaldo:** El procedimiento paso a paso y resultados completos se documentan en el Capítulo VI del informe final ([`../docs/Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.docx`](../docs/Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.docx)), [`./bi/README.txt`](./bi/README.txt) y [`./big_data/README.md`](./big_data/README.md).

---

## 1. Experimentos orientados a Business Intelligence (`experimentos/bi/`)

| Archivo | Rol / Experimento | Propósito de la prueba |
| :--- | :--- | :--- |
| [`AUMENTAR_BD_Cafeteria_100K_INSERTS.sql`](./bi/AUMENTAR_BD_Cafeteria_100K_INSERTS.sql) | Preparación (`100K`) | Inserta en una transacción `+46,000` clientes, `+58,813` pedidos y `+100,000` detalles en `BD_Cafeteria` (`109,357` líneas totales). |
| [`AUMENTAR_BD_Cafeteria_1M_INSERTS.sql`](./bi/AUMENTAR_BD_Cafeteria_1M_INSERTS.sql) | Preparación (`1M`) | Ampliación acumulada: inserta `+460,000` clientes, `+588,238` pedidos y `+1,000,000` detalles (`1,109,357` líneas totales). |
| [`EXP-BI-01-1.1_ETL_100K.sql`](./bi/EXP-BI-01-1.1_ETL_100K.sql) | `EXP-BI-01` (`100K`) | Medición del tiempo de carga ETL (`dbo.usp_ETL_CargaCompleta`) y consistencia con `109,357` registros. |
| [`EXP-BI-01-1.2_ETL_1M_acumulado.sql`](./bi/EXP-BI-01-1.2_ETL_1M_acumulado.sql) | `EXP-BI-01` (`1M`) | Medición del ETL acumulado con `1,109,357` registros en `DETALLE_PEDIDO` y validación de integridad. |
| [`EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql`](./bi/EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql) | `EXP-BI-01` (Memoria) | Monitoreo de memoria física de SQL Server (60 muestras) en paralelo durante la ejecución del ETL. |
| [`EXP-BI-02..sql`](./bi/EXP-BI-02..sql) | `EXP-BI-02` | Medición comparativa OLTP (`BD_Cafeteria`) vs. OLAP/Data Mart (`Cafeteria_DM`) en 30 repeticiones. |
| [`EXP-BI-03.sql`](./bi/EXP-BI-03.sql) | `EXP-BI-03` | Carga ETL completa de `1,109,357` registros, throughput y consistencia OLTP–OLAP. |
| [`EXP-BI-04.sql`](./bi/EXP-BI-04.sql) | `EXP-BI-04` | Efecto de los índices no agrupados (`IX_EXPBI04_DETALLE_ID_PEDIDO` y `IX_EXPBI04_FACT_ID_PEDIDO`) en 500 repeticiones. |
| [`EXP-BI-05.sql`](./bi/EXP-BI-05.sql) | `EXP-BI-05` | Comparación entre filtro directo y `ISNULL()` sobre `Fact_Ventas` en 30 repeticiones y planes de ejecución. |
| [`README.txt`](./bi/README.txt) | Guía BI | Manual introductorio con instrucciones paso a paso y resultados observados en SSMS. |

---

## 2. Experimentos orientados a Big Data (`experimentos/big_data/`)

| Archivo | Pruebas incluidas | Propósito en Apache Spark |
| :--- | :--- | :--- |
| [`EXP-BD-1-5.ipynb`](./big_data/EXP-BD-1-5.ipynb) | `EXP-BD-01` a `EXP-BD-05` | Escalabilidad `1x` a `100x` (`935,700` filas); comparación `CSV` vs. `Delta Bronze` vs. `Delta Gold`; inyección de 60 defectos y validación de limpieza; Join sin optimizar vs. *Column Pruning* + *Filter Pushdown* + *Broadcast*; API DataFrame vs. Spark SQL y conciliación de KPIs. |
| [`README.md`](./big_data/README.md) | Documentación Big Data | Índice de pruebas, matriz de resultados y enlaces directos a las evidencias en Databricks. |
