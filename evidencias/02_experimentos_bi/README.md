# Evidencias de los experimentos BI (EXP-BI-01 a EXP-BI-05)

Capturas de SQL Server Management Studio de los experimentos BI del informe final.
Los scripts que las generan están en `experimentos/bi/`.

| Código | Experimento | Script | Capturas |
|---|---|---|---|
| E-23 | EXP-BI-01: rendimiento del ETL con 100K y 1M de registros y monitoreo de memoria | `EXP-BI-01-1.1_ETL_100K.sql`, `EXP-BI-01-1.2_ETL_1M_acumulado.sql`, `EXP-BI-01-1.3_Monitoreo_Memoria_ETL.sql` | `E23_BI01_1` a `E23_BI01_10` |
| E-24 | EXP-BI-02: consulta de agregación OLTP vs. OLAP (30 mediciones) | `EXP-BI-02..sql` | `E24_BI02_1` y `E24_BI02_2` |
| E-25 | EXP-BI-03: escalabilidad del ETL con 1,109,357 registros | `EXP-BI-03.sql` | `E25_BI03_1` a `E25_BI03_3` |
| E-26 | EXP-BI-04: efecto de los índices no agrupados (500 repeticiones) | `EXP-BI-04.sql` | `E26_BI04_1` a `E26_BI04_3` |
| E-27 | EXP-BI-05: filtro directo vs. ISNULL (30 repeticiones) | `EXP-BI-05.sql` | `E27_BI05_1` a `E27_BI05_7` |
