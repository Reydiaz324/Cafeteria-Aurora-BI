/*
  EXP-BI-01-1.1
  Evaluación ETL: escenario con 100K registros adicionales.

  IMPORTANTE:
  - Este archivo NO inserta los 100 000 registros.
  - Ejecutar el script de ampliación 100K entregado para BD_Cafeteria
    solamente una vez sobre la base de datos de partida.
  - Luego ejecutar este archivo para contar y medir el ETL.
*/

USE BD_Cafeteria;
GO

-- 1. Verificar el volumen OLTP después de la ampliación 100K
SELECT 'CLIENTE' AS Tabla, COUNT(*) AS Total_Registros
FROM dbo.CLIENTE
UNION ALL
SELECT 'PEDIDO', COUNT(*)
FROM dbo.PEDIDO
UNION ALL
SELECT 'DETALLE_PEDIDO', COUNT(*)
FROM dbo.DETALLE_PEDIDO;
GO

-- 2. Ejecutar y medir el proceso ETL
USE Cafeteria_DM;
GO

DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);

SET @Inicio = SYSDATETIME();

EXEC dbo.usp_ETL_CargaCompleta;

SET @Fin = SYSDATETIME();

SELECT
    DATEDIFF_BIG(MILLISECOND, @Inicio, @Fin) AS Tiempo_Total_ETL_ms,
    CAST(DATEDIFF_BIG(MILLISECOND, @Inicio, @Fin) / 1000.0 AS DECIMAL(18,3))
        AS Tiempo_Total_ETL_segundos;
GO

-- 3. Validar registros de origen y destino y monto total del Data Mart
SELECT
    (SELECT COUNT(*) FROM BD_Cafeteria.dbo.DETALLE_PEDIDO) AS RegistrosOrigen,
    (SELECT COUNT(*) FROM dbo.Fact_Ventas) AS RegistrosDestino,
    (SELECT COALESCE(SUM(Subtotal), 0) FROM dbo.Fact_Ventas) AS MontoTotal,
    CASE
        WHEN (SELECT COUNT(*) FROM BD_Cafeteria.dbo.DETALLE_PEDIDO)
           = (SELECT COUNT(*) FROM dbo.Fact_Ventas)
        THEN 'CORRECTO'
        ELSE 'REVISAR'
    END AS Estado;
GO
