# Dataset Dimensional (`Cafeteria_DM`)

Archivos CSV exportados directamente del Data Mart en estrella (`Cafeteria_DM`) en UTF-8 con encabezados.

| Archivo | Filas de datos | Descripción |
| :--- | :---: | :--- |
| `Fact_Ventas.csv` | 9,357 | Tabla de hechos transaccionales (`cantidad` = 12,110 u., `monto_total` = S/ 131,572.50, `id_pedido_original` = 5,500 pedidos) |
| `Dim_Cliente.csv` | 4,300 | Dimensión de clientes con nombres sintéticos y teléfono (`ISNULL` → `'Sin teléfono'`) |
| `Dim_Producto.csv` | 22 | Catálogo desnormalizado con categoría y precio de lista |
| `Dim_Empleado.csv` | 5 | Personal y turno asignado (`Mañana` / `Tarde`), sin DNI ni sueldo |
| `Dim_MetodoPago.csv` | 5 | Métodos de pago normalizados (`Yape`, `Plin`, `Tarjeta Débito`, `Tarjeta Crédito`, `Efectivo`) |
| `Dim_Tiempo.csv` | 289 | Calendario operativo del 05/01/2026 al 20/10/2026 (`AAAAMMDD`) |

> **Nota ética y privacidad (Ley N.° 29733):** Todos los registros provienen de un dataset sintético generado con fines estrictamente académicos; no existen datos personales reales, DNI ni sueldos.
