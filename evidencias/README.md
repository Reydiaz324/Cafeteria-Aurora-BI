# Carpeta de Evidencias — Proyecto Cafetería Aurora

Registro consolidado de las **45 capturas técnicas** y **logs de validación** correspondientes al desarrollo, despliegue, pruebas y los **10 experimentos** (5 de BI en SQL Server/Power BI + 5 de Big Data en Databricks/Delta Lake + conciliación integral `EXP-03`).

## Estructura

| Carpeta | Contenido | Archivos |
| :--- | :--- | :---: |
| `01_bi_arquitectura_etl/` | Tablas OLTP, modelo estrella, arquitectura, Job SQL Agent, ETL, pruebas y dashboard Power BI | 14 PNG |
| `02_experimentos_bi/` | Evidencias experimentales `BI-01` a `BI-05` en SQL Server / SSMS | 9 PNG |
| `03_big_data_databricks/` | Arquitectura 4 capas, EDA PySpark, capas Medallion (Bronze/Silver/Gold), Dashboard AI/BI y Genie | 14 PNG |
| `04_experimentos_big_data/` | Evidencias experimentales `BD-01` a `BD-05` y resumen consolidado en Databricks | 7 PNG |
| `05_logs_y_validaciones/` | Salida real de KPIs en `Cafeteria_DM` y matriz de conciliación entre plataformas | 2 archivos |

## Índice Completo de Evidencias

### `01_bi_arquitectura_etl/`
- [`E01_tablas_BD_Cafeteria_SSMS.png`](./01_bi_arquitectura_etl/E01_tablas_BD_Cafeteria_SSMS.png)
- [`E04_arquitectura_integrada_BI.png`](./01_bi_arquitectura_etl/E04_arquitectura_integrada_BI.png)
- [`E03_modelo_estrella_Cafeteria_DM.png`](./01_bi_arquitectura_etl/E03_modelo_estrella_Cafeteria_DM.png)
- [`E06_flujo_ETL_calidad.png`](./01_bi_arquitectura_etl/E06_flujo_ETL_calidad.png)
- [`E14_job_SQL_Server_Agent_JOB_ETL_CAFETERIA.png`](./01_bi_arquitectura_etl/E14_job_SQL_Server_Agent_JOB_ETL_CAFETERIA.png)
- [`E09_ejecucion_SP_EJECUTAR_ETL_VENTAS.png`](./01_bi_arquitectura_etl/E09_ejecucion_SP_EJECUTAR_ETL_VENTAS.png)
- [`E15_pruebas_T03_T04_T09_integridad_seguridad.png`](./01_bi_arquitectura_etl/E15_pruebas_T03_T04_T09_integridad_seguridad.png)
- [`Entorno_SSMS_version.png`](./01_bi_arquitectura_etl/Entorno_SSMS_version.png)
- [`Entorno_PowerBI_version.png`](./01_bi_arquitectura_etl/Entorno_PowerBI_version.png)
- [`E13_dashboard_PowerBI_general.png`](./01_bi_arquitectura_etl/E13_dashboard_PowerBI_general.png)
- [`E13_dashboard_PowerBI_detalle_1.png`](./01_bi_arquitectura_etl/E13_dashboard_PowerBI_detalle_1.png)
- [`E13_dashboard_PowerBI_detalle_2.png`](./01_bi_arquitectura_etl/E13_dashboard_PowerBI_detalle_2.png)
- [`E14_dashboard_PowerBI_turno_manana.png`](./01_bi_arquitectura_etl/E14_dashboard_PowerBI_turno_manana.png)
- [`E14_dashboard_PowerBI_turno_tarde.png`](./01_bi_arquitectura_etl/E14_dashboard_PowerBI_turno_tarde.png)

### `02_experimentos_bi/`
- [`BI01_tiempos_OLTP_vs_DataMart.png`](./02_experimentos_bi/BI01_tiempos_OLTP_vs_DataMart.png)
- [`BI01_lecturas_logicas_STATISTICS_IO_TIME.png`](./02_experimentos_bi/BI01_lecturas_logicas_STATISTICS_IO_TIME.png)
- [`BI02_escalabilidad_ETL_y_consultas_x1_a_x50.png`](./02_experimentos_bi/BI02_escalabilidad_ETL_y_consultas_x1_a_x50.png)
- [`BI03_indices_PK_vs_FK_vs_Columnstore.png`](./02_experimentos_bi/BI03_indices_PK_vs_FK_vs_Columnstore.png)
- [`BI04_carga_completa_vs_incremental.png`](./02_experimentos_bi/BI04_carga_completa_vs_incremental.png)
- [`BI05_defectos_inyectados_staging.png`](./02_experimentos_bi/BI05_defectos_inyectados_staging.png)
- [`BI05_resumen_ETL_con_reglas_calidad.png`](./02_experimentos_bi/BI05_resumen_ETL_con_reglas_calidad.png)
- [`BI05_filas_rechazadas_ETL_RECHAZADOS_EXP.png`](./02_experimentos_bi/BI05_filas_rechazadas_ETL_RECHAZADOS_EXP.png)
- [`BI05_validacion_cero_duplicados_Fact_Ventas.png`](./02_experimentos_bi/BI05_validacion_cero_duplicados_Fact_Ventas.png)

### `03_big_data_databricks/`
- [`BD_arquitectura_4_capas_Databricks.png`](./03_big_data_databricks/BD_arquitectura_4_capas_Databricks.png)
- [`E17_conteo_filas_CSV_spark_read.png`](./03_big_data_databricks/E17_conteo_filas_CSV_spark_read.png)
- [`E17_estadisticos_describe_pedido.png`](./03_big_data_databricks/E17_estadisticos_describe_pedido.png)
- [`E17_ingresos_mensuales_groupBy.png`](./03_big_data_databricks/E17_ingresos_mensuales_groupBy.png)
- [`E18_perfil_calidad_capa_Bronze.png`](./03_big_data_databricks/E18_perfil_calidad_capa_Bronze.png)
- [`E18_tabla_calidad_rechazos.png`](./03_big_data_databricks/E18_tabla_calidad_rechazos.png)
- [`E18_comparacion_Bronze_vs_Silver.png`](./03_big_data_databricks/E18_comparacion_Bronze_vs_Silver.png)
- [`E18_tablas_Delta_cafeteria_silver.png`](./03_big_data_databricks/E18_tablas_Delta_cafeteria_silver.png)
- [`E19_resumen_26_tablas_Medallion_Bronze_Silver_Gold.png`](./03_big_data_databricks/E19_resumen_26_tablas_Medallion_Bronze_Silver_Gold.png)
- [`E20_conciliacion_KPI_SQL_vs_Databricks_Gold.png`](./03_big_data_databricks/E20_conciliacion_KPI_SQL_vs_Databricks_Gold.png)
- [`E20_dashboard_analitico_Databricks_AIBI.png`](./03_big_data_databricks/E20_dashboard_analitico_Databricks_AIBI.png)
- [`E20_genie_ingresos_totales.png`](./03_big_data_databricks/E20_genie_ingresos_totales.png)
- [`E20_genie_producto_mas_vendido.png`](./03_big_data_databricks/E20_genie_producto_mas_vendido.png)
- [`E20_genie_ventas_por_turno.png`](./03_big_data_databricks/E20_genie_ventas_por_turno.png)

### `04_experimentos_big_data/`
- [`BD01_escalabilidad_volumen_x1_a_x100.png`](./04_experimentos_big_data/BD01_escalabilidad_volumen_x1_a_x100.png)
- [`BD02_formato_CSV_vs_Delta.png`](./04_experimentos_big_data/BD02_formato_CSV_vs_Delta.png)
- [`BD03_inferSchema_vs_esquema_explicito.png`](./04_experimentos_big_data/BD03_inferSchema_vs_esquema_explicito.png)
- [`BD04_particionamiento_vs_ZORDER.png`](./04_experimentos_big_data/BD04_particionamiento_vs_ZORDER.png)
- [`BD05_defectos_inyectados_Spark.png`](./04_experimentos_big_data/BD05_defectos_inyectados_Spark.png)
- [`BD05_resultados_sin_reglas_vs_Silver.png`](./04_experimentos_big_data/BD05_resultados_sin_reglas_vs_Silver.png)
- [`BD_resumen_consolidado_BD01_a_BD05.png`](./04_experimentos_big_data/BD_resumen_consolidado_BD01_a_BD05.png)

### `05_logs_y_validaciones/`
- [`validacion_kpis_Cafeteria_DM.txt`](./05_logs_y_validaciones/validacion_kpis_Cafeteria_DM.txt)
- [`validacion_conciliacion_plataformas.md`](./05_logs_y_validaciones/validacion_conciliacion_plataformas.md)
