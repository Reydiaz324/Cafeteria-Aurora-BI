
/* ============================================================
   EXP-BI-05
   EVALUACION DE CONSULTAS SQL OPTIMIZADAS Y NO OPTIMIZADAS
   Proyecto: Cafeteria Aurora

   Tabla: Cafeteria_DM.dbo.Fact_Ventas
   Indice: IX_EXPBI04_FACT_ID_PEDIDO
   Pedido evaluado: 437212
   Repeticiones: 30 por consulta
   ============================================================ */

USE Cafeteria_DM;
GO

SET NOCOUNT ON;

DECLARE @Pedido INT = 437212;
DECLARE @i INT;
DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);
DECLARE @Tiempo BIGINT;

DECLARE @Registros BIGINT;
DECLARE @Cantidad BIGINT;
DECLARE @Monto DECIMAL(38,2);

CREATE TABLE #Resultados_EXP_BI_05
(
    Tipo_Consulta VARCHAR(40),
    Repeticiones INT,
    Tiempo_Total_Microsegundos BIGINT,
    Promedio_Microsegundos DECIMAL(18,2),
    Promedio_Milisegundos DECIMAL(18,4),
    Registros BIGINT,
    Cantidad_Total BIGINT,
    Monto_Total DECIMAL(38,2)
);

-- ============================================================
-- 1. ACTIVAR ESTADISTICAS DE SQL SERVER
-- ============================================================

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- ============================================================
-- 2. CONSULTA A: OPTIMIZADA
-- FILTRO DIRECTO SOBRE LA COLUMNA INDEXADA
-- ============================================================

SET @i = 1;
SET @Inicio = SYSDATETIME();

WHILE @i <= 30
BEGIN
    SELECT
        @Registros = COUNT_BIG(*),
        @Cantidad = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(monto_total)
    FROM dbo.Fact_Ventas
    WHERE id_pedido_original = @Pedido;

    SET @i = @i + 1;
END;

SET @Fin = SYSDATETIME();

SET @Tiempo = DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);

INSERT INTO #Resultados_EXP_BI_05
VALUES
(
    'CONSULTA OPTIMIZADA',
    30,
    @Tiempo,
    CAST(@Tiempo AS DECIMAL(18,2)) / 30,
    CAST(@Tiempo AS DECIMAL(18,4)) / 30000,
    @Registros,
    @Cantidad,
    @Monto
);

-- ============================================================
-- 3. CONSULTA B: NO OPTIMIZADA
-- FUNCION APLICADA SOBRE LA COLUMNA
-- ============================================================

SET @i = 1;
SET @Inicio = SYSDATETIME();

WHILE @i <= 30
BEGIN
    SELECT
        @Registros = COUNT_BIG(*),
        @Cantidad = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(monto_total)
    FROM dbo.Fact_Ventas
    WHERE ISNULL(id_pedido_original, 0) = @Pedido;

    SET @i = @i + 1;
END;

SET @Fin = SYSDATETIME();

SET @Tiempo = DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);

INSERT INTO #Resultados_EXP_BI_05
VALUES
(
    'CONSULTA NO OPTIMIZADA',
    30,
    @Tiempo,
    CAST(@Tiempo AS DECIMAL(18,2)) / 30,
    CAST(@Tiempo AS DECIMAL(18,4)) / 30000,
    @Registros,
    @Cantidad,
    @Monto
);

-- ============================================================
-- 4. RESULTADOS GENERALES
-- ============================================================

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;

SELECT *
FROM #Resultados_EXP_BI_05
ORDER BY
    CASE
        WHEN Tipo_Consulta = 'CONSULTA OPTIMIZADA' THEN 1
        ELSE 2
    END;

-- ============================================================
-- 5. COMPARACION DE RENDIMIENTO
-- ============================================================

SELECT
    A.Promedio_Milisegundos AS Tiempo_Optimizado_ms,
    B.Promedio_Milisegundos AS Tiempo_No_Optimizado_ms,

    CAST(
        (B.Promedio_Milisegundos - A.Promedio_Milisegundos)
        / NULLIF(B.Promedio_Milisegundos, 0) * 100
        AS DECIMAL(10,2)
    ) AS Reduccion_Tiempo_Porcentual,

    CASE
        WHEN A.Promedio_Milisegundos < B.Promedio_Milisegundos
            THEN 'OPTIMIZADA MAS RAPIDA'
        WHEN A.Promedio_Milisegundos > B.Promedio_Milisegundos
            THEN 'NO OPTIMIZADA MAS RAPIDA'
        ELSE 'TIEMPOS IGUALES'
    END AS Resultado
FROM #Resultados_EXP_BI_05 A
CROSS JOIN #Resultados_EXP_BI_05 B
WHERE A.Tipo_Consulta = 'CONSULTA OPTIMIZADA'
  AND B.Tipo_Consulta = 'CONSULTA NO OPTIMIZADA';

-- ============================================================
-- 6. VALIDACION DE RESULTADOS
-- ============================================================

SELECT
    Tipo_Consulta,
    Registros,
    Cantidad_Total,
    Monto_Total,
    CASE
        WHEN Registros = 3
         AND Cantidad_Total = 3
         AND Monto_Total = 27.50
        THEN 'RESULTADO CORRECTO'
        ELSE 'REVISAR RESULTADOS'
    END AS Estado
FROM #Resultados_EXP_BI_05;

DROP TABLE #Resultados_EXP_BI_05;

PRINT 'EXPERIMENTO EXP-BI-05 FINALIZADO';
GO
