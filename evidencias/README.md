# Carpeta de Evidencias — Proyecto Cafetería Aurora

Registro consolidado de las **capturas técnicas** y **logs de validación** correspondientes al desarrollo, despliegue, pruebas y experimentos (`EXP-BI-01` a `EXP-BI-05` en SQL Server/Power BI, `EXP-BD-01` a `EXP-BD-05` en Databricks/Delta Lake y conciliación `EXP-03`).

## Estructura

| Carpeta | Contenido | Archivos |
| :--- | :--- | :---: |
| `01_bi_arquitectura_etl/` | Tablas OLTP, modelo estrella, arquitectura, Job SQL Agent, ETL, pruebas y dashboard Power BI | 14 PNG |
| `02_experimentos_bi/` | Evidencias experimentales `EXP-BI-01` a `EXP-BI-05` en SQL Server (`E23`–`E27` + cero duplicados) e índice propio | 26 PNG + `README.md` |
| `03_big_data_databricks/` | Arquitectura 4 capas, EDA PySpark, capas Medallion (Bronze/Silver/Gold), Dashboard AI/BI y Genie | 14 PNG |
| `04_experimentos_big_data/` | Evidencias experimentales `EXP-BD-01` a `EXP-BD-05` en Databricks (`E18`–`E22`) e índice propio | 9 PNG + `README.md` |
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
Índice detallado en [`02_experimentos_bi/README.md`](./02_experimentos_bi/README.md):
- [`BI05_validacion_cero_duplicados_Fact_Ventas.png`](./02_experimentos_bi/BI05_validacion_cero_duplicados_Fact_Ventas.png)
- `E23` (`EXP-BI-01` — 100K, 1M acumulado y memoria): [`E23_BI01_1_carga_inicial_DataMart.png`](./02_experimentos_bi/E23_BI01_1_carga_inicial_DataMart.png) … [`E23_BI01_10_ETL_monitoreado_tiempo.png`](./02_experimentos_bi/E23_BI01_10_ETL_monitoreado_tiempo.png) (10 capturas)
- `E24` (`EXP-BI-02` — OLTP vs. OLAP): [`E24_BI02_1_primera_medicion_OLTP_vs_OLAP.png`](./02_experimentos_bi/E24_BI02_1_primera_medicion_OLTP_vs_OLAP.png), [`E24_BI02_2_30_mediciones_resumen.png`](./02_experimentos_bi/E24_BI02_2_30_mediciones_resumen.png)
- `E25` (`EXP-BI-03` — ETL 1,109,357 filas): [`E25_BI03_1_resumen_carga_ETL.png`](./02_experimentos_bi/E25_BI03_1_resumen_carga_ETL.png), [`E25_BI03_2_tiempo_y_rendimiento.png`](./02_experimentos_bi/E25_BI03_2_tiempo_y_rendimiento.png), [`E25_BI03_3_consistencia_OLTP_OLAP.png`](./02_experimentos_bi/E25_BI03_3_consistencia_OLTP_OLAP.png)
- `E26` (`EXP-BI-04` — Índices no agrupados): [`E26_BI04_1_mediciones_antes_despues.png`](./02_experimentos_bi/E26_BI04_1_mediciones_antes_despues.png), [`E26_BI04_2_comparacion_porcentual.png`](./02_experimentos_bi/E26_BI04_2_comparacion_porcentual.png), [`E26_BI04_3_indices_creados.png`](./02_experimentos_bi/E26_BI04_3_indices_creados.png)
- `E27` (`EXP-BI-05` — Filtro directo vs. `ISNULL`): [`E27_BI05_1_indice_Fact_Ventas.png`](./02_experimentos_bi/E27_BI05_1_indice_Fact_Ventas.png) … [`E27_BI05_7_finalizacion.png`](./02_experimentos_bi/E27_BI05_7_finalizacion.png) (7 capturas)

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
Índice detallado en [`04_experimentos_big_data/README.md`](./04_experimentos_big_data/README.md):
- [`E18_BD01_escalabilidad_1x_a_100x.png`](./04_experimentos_big_data/E18_BD01_escalabilidad_1x_a_100x.png)
- [`E19_BD02_CSV_vs_Delta_Bronze_Gold.png`](./04_experimentos_big_data/E19_BD02_CSV_vs_Delta_Bronze_Gold.png)
- [`E20_BD03_1_describe_antes_limpieza.png`](./04_experimentos_big_data/E20_BD03_1_describe_antes_limpieza.png)
- [`E20_BD03_2_describe_despues_limpieza.png`](./04_experimentos_big_data/E20_BD03_2_describe_despues_limpieza.png)
- [`E20_BD03_3_filas_validas_y_defectos.png`](./04_experimentos_big_data/E20_BD03_3_filas_validas_y_defectos.png)
- [`E20_BD03_4_defectos_eliminados_ingresos.png`](./04_experimentos_big_data/E20_BD03_4_defectos_eliminados_ingresos.png)
- [`E21_BD04_join_sin_optimizar_vs_optimizado.png`](./04_experimentos_big_data/E21_BD04_join_sin_optimizar_vs_optimizado.png)
- [`E22_BD05_1_DataFrame_vs_SparkSQL.png`](./04_experimentos_big_data/E22_BD05_1_DataFrame_vs_SparkSQL.png)
- [`E22_BD05_2_conciliacion_KPIs.png`](./04_experimentos_big_data/E22_BD05_2_conciliacion_KPIs.png)

### `05_logs_y_validaciones/`
- [`validacion_kpis_Cafeteria_DM.txt`](./05_logs_y_validaciones/validacion_kpis_Cafeteria_DM.txt)
- [`validacion_conciliacion_plataformas.md`](./05_logs_y_validaciones/validacion_conciliacion_plataformas.md)
