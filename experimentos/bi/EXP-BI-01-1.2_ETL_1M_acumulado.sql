/*
  EXP-BI-01-1.2
  Evaluación ETL: escenario acumulado de 1M adicional.

  IMPORTANTE:
  - El escenario es ACUMULATIVO: parte de los 109 357 detalles del escenario 100K
    y añade 1 000 000, alcanzando 1 109 357 detalles.
  - Este archivo NO inserta el millón de registros.
  - Ejecutar el script de ampliación 1M solamente una vez sobre el escenario 100K.
*/

USE BD_Cafeteria;
GO

-- 1. Verificar el volumen OLTP acumulado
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

-- 3. Validar registros de origen y destino y monto total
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

-- 4. Validaciones de integridad sobre OLTP
-- Se usan los nombres de columnas que se emplearon en la consulta de la prueba.
SELECT
    (
        SELECT COUNT(*)
        FROM BD_Cafeteria.dbo.PEDIDO P
        WHERE NOT EXISTS (
            SELECT 1
            FROM BD_Cafeteria.dbo.DETALLE_PEDIDO D
            WHERE D.id_pedido = P.id_pedido
        )
    ) AS pedidos_sin_detalle,
    (
        SELECT COUNT(*)
        FROM BD_Cafeteria.dbo.PEDIDO P
        WHERE ABS(
            P.total -
            (
                SELECT COALESCE(SUM(D.subtotal), 0)
                FROM BD_Cafeteria.dbo.DETALLE_PEDIDO D
                WHERE D.id_pedido = P.id_pedido
            )
        ) > 0.01
    ) AS pedidos_total_descuadrado,
    (
        SELECT COUNT(*)
        FROM BD_Cafeteria.dbo.DETALLE_PEDIDO
        WHERE subtotal < 0
    ) AS subtotales_incorrectos;
GO
