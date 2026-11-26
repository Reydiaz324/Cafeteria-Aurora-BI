# Conciliación entre Plataformas (SQL Server, Azure SQL, Power BI y Databricks)

| Indicador / Métrica | SQL Server Local (`Cafeteria_DM`) | Azure SQL (`Elastic Query`) | Power BI (`Cafeteria_Aurora_Dashboard.pbix`) | Databricks Capa Gold (`cafeteria_gold`) | Estado |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Ingresos Totales** | S/ 131,572.50 | S/ 131,572.50 | S/ 131.57 mil | S/ 131,572.50 | Conciliado (Dif = 0) |
| **Líneas de Venta (`Fact_Ventas`)** | 9,357 | 9,357 | 9,357 | 9,357 | Conciliado |
| **Total de Pedidos Únicos** | 5,500 | 5,500 | 5,500 | 5,500 | Conciliado |
| **Unidades Vendidas** | 12,110 | 12,110 | 12,110 | 12,110 | Conciliado |
| **Ticket Promedio por Pedido** | S/ 23.92 | S/ 23.92 | S/ 23.92 (corregido DAX `id_pedido_original`) | S/ 23.92 | Conciliado |
| **Mes Pico (Ingresos)** | Mayo (S/ 14,606.50) | Mayo (S/ 14,606.50) | Mayo | Mayo (S/ 14.61 mil) | Conciliado |
| **Mes Pico (Pedidos)** | Agosto (619 pedidos) | Agosto (619 pedidos) | Agosto | Agosto (619 pedidos) | Conciliado |
| **Producto Líder (Unidades)** | Caramelo Frapuccino (622 u.) | Caramelo Frapuccino (622 u.) | Caramelo Frapuccino | Caramelo Frapuccino (622 u.) | Conciliado |
| **Categoría Líder (Ingresos / Unidades)** | Frappuccinos (S/ 44,964.50) / Postres (3,919 u.) | Frappuccinos / Postres | Frappuccinos / Postres | Frappuccinos / Postres | Conciliado |
| **Método de Pago Líder** | Yape (S/ 52,689.50; 40.05 %; 2,201 ped.) | Yape (40.05 %) | Yape (40.05 %) | Yape (S/ 52.69 k; 2.2 k ped.) | Conciliado |

## Benchmark `BI-01` (10 repeticiones tras 1 warmup, `SET STATISTICS TIME ON` en `.\SQLEXPRESS`)
- **`BD_Cafeteria` (OLTP):** media `85.00 ms` (`0.085 s`), desv. estándar `18.35 ms`, rango `75–136 ms`.
- **`Cafeteria_DM` (Data Mart):** media `136.20 ms` (`0.136 s`), desv. estándar `3.71 ms`, rango `133–144 ms`.
- **Conclusión:** ambos cumplen `< 3.0 s`; el Data Mart reduce 5× la variabilidad y evita bloquear la operación de caja.
