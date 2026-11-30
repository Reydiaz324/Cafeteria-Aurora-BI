USE BD_Cafeteria
GO
IF OBJECT_ID('Cafeteria_DM.dbo.usp_ETL_CargaCompleta', 'P') IS NULL
    THROW 50003, 'No existe Cafeteria_DM.dbo.usp_ETL_CargaCompleta.', 1;
GO

/*-----------------------------------------------------------------------------
 PASO 2. Medir el volumen de origen antes de ejecutar el ETL.
-----------------------------------------------------------------------------*/
DECLARE @RegistrosOrigen BIGINT;

SELECT @RegistrosOrigen = COUNT_BIG(*)
FROM BD_Cafeteria.dbo.DETALLE_PEDIDO;

PRINT 'Registros de origen DETALLE_PEDIDO: '
    + CONVERT(VARCHAR(30), @RegistrosOrigen);
GO

/*-----------------------------------------------------------------------------
 PASO 3. Ejecutar y medir el procedimiento ETL.
-----------------------------------------------------------------------------*/
DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);
DECLARE @TiempoMs BIGINT;
DECLARE @RegistrosOrigen BIGINT;
DECLARE @RegistrosDestino BIGINT;
DECLARE @MontoTotal DECIMAL(19,2);
DECLARE @Throughput DECIMAL(19,2);

SELECT @RegistrosOrigen = COUNT_BIG(*)
FROM BD_Cafeteria.dbo.DETALLE_PEDIDO;

SET @Inicio = SYSDATETIME();

EXEC Cafeteria_DM.dbo.usp_ETL_CargaCompleta;

SET @Fin = SYSDATETIME();

SET @TiempoMs = DATEDIFF_BIG(MILLISECOND, @Inicio, @Fin);

SELECT
    @RegistrosDestino = COUNT_BIG(*),
    @MontoTotal = COALESCE(SUM(monto_total), 0)
FROM Cafeteria_DM.dbo.Fact_Ventas;

SET @Throughput =
    CASE
        WHEN @TiempoMs > 0
            THEN (@RegistrosDestino * 1000.0) / @TiempoMs
        ELSE NULL
    END;

/*-----------------------------------------------------------------------------
 PASO 4. Mostrar resultados de rendimiento y consistencia.
-----------------------------------------------------------------------------*/
SELECT
    'EXP-BI-03' AS Codigo_Experimento,
    @RegistrosOrigen AS Registros_Origen,
    @RegistrosDestino AS Registros_Destino,
    @TiempoMs AS Tiempo_Total_ETL_ms,
    CAST(@TiempoMs / 1000.0 AS DECIMAL(18,3)) AS Tiempo_Total_ETL_segundos,
    @Throughput AS Throughput_Registros_Segundo,
    @MontoTotal AS Monto_Total_Soles,
    CASE
        WHEN @RegistrosOrigen = @RegistrosDestino
            THEN 'CORRECTO: origen y destino coinciden'
        ELSE 'REVISAR: existe diferencia entre origen y destino'
    END AS Validacion_Registros;
GO

/*-----------------------------------------------------------------------------
 PASO 5. Consulta de control independiente del resultado anterior.
-----------------------------------------------------------------------------*/
SELECT
    (SELECT COUNT_BIG(*)
     FROM BD_Cafeteria.dbo.DETALLE_PEDIDO) AS Registros_OLTP,
    (SELECT COUNT_BIG(*)
     FROM Cafeteria_DM.dbo.Fact_Ventas) AS Registros_OLAP,
    CASE
        WHEN (SELECT COUNT_BIG(*)
              FROM BD_Cafeteria.dbo.DETALLE_PEDIDO)
           = (SELECT COUNT_BIG(*)
              FROM Cafeteria_DM.dbo.Fact_Ventas)
        THEN 'COINCIDEN'
        ELSE 'NO COINCIDEN'
    END AS Estado_Consistencia;
GO