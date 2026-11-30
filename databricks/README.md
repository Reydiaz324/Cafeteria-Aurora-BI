# Solución Big Data — Databricks y Apache Spark (`databricks/`)

Esta carpeta contiene el notebook oficial de procesamiento Big Data y los ocho datasets operacionales fuente utilizados en **Databricks Free Edition** con **Unity Catalog Volumes**, **PySpark** y **Delta Lake** bajo la arquitectura **Medallion** (capas Bronze, Silver y Gold).

---

## Contenido de la carpeta

| Artefacto | Descripción |
| :--- | :--- |
| [`01_Carga_Datos_Cafeteria 2026.ipynb`](./01_Carga_Datos_Cafeteria%202026.ipynb) | Notebook principal (**133 celdas**): lectura desde `/Volumes/workspace/cafeteria_aurora/datos_csv/archivos`, Análisis Exploratorio (EDA), limpieza y validación (nulos, duplicados, negativos, integridad referencial y normalización de texto), transformaciones PySpark, arquitectura Medallion (**Bronze / Silver / Gold**), persistencia Delta Lake y visualizaciones. |
| [`Big_Data_Cafeteria/`](./Big_Data_Cafeteria/) | Conjunto de los **8 archivos CSV operacionales** cargados al Volumen de Databricks (`CATEGORIA.csv`, `PRODUCTO.csv`, `EMPLEADO.csv`, `CLIENTE.csv`, `PEDIDO.csv`, `DETALLE_PEDIDO.csv`, `INVENTARIO.csv` y `PROVEEDOR.csv`). |

---

## Experimentos asociados en Big Data

El notebook específico con la batería de experimentos ejecutados en Apache Spark (`EXP-BD-01` a `EXP-BD-05`) se encuentra organizado en la carpeta independiente de experimentos:

* Notebook experimental: [`../experimentos/big_data/EXP-BD-1-5.ipynb`](../experimentos/big_data/EXP-BD-1-5.ipynb)
* Guía de experimentos Big Data: [`../experimentos/big_data/README.md`](../experimentos/big_data/README.md)
* Evidencias de ejecución: [`../evidencias/03_big_data_databricks/`](../evidencias/03_big_data_databricks/) y [`../evidencias/04_experimentos_big_data/`](../evidencias/04_experimentos_big_data/)
