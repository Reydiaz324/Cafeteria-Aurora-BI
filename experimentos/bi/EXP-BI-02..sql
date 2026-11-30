
/*
 EXP-BI-02
 Primera medición: OLTP vs. OLAP
*/

SET NOCOUNT ON;

DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);

DECLARE @TiempoOLTP BIGINT;
DECLARE @TiempoOLAP BIGINT;


-- CONSULTA EN OLTP


SET @Inicio = SYSDATETIME();

SELECT
    COUNT_BIG(*) AS Total_Registros,
    SUM(CONVERT(BIGINT, cantidad)) AS Total_Unidades,
    SUM(subtotal) AS Monto_Total
FROM BD_Cafeteria.dbo.DETALLE_PEDIDO;

SET @Fin = SYSDATETIME();

SET @TiempoOLTP =
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);


-- CONSULTA EN OLAP


SET @Inicio = SYSDATETIME();

SELECT
    COUNT_BIG(*) AS Total_Registros,
    SUM(CONVERT(BIGINT, cantidad)) AS Total_Unidades,
    SUM(monto_total) AS Monto_Total
FROM Cafeteria_DM.dbo.Fact_Ventas;

SET @Fin = SYSDATETIME();

SET @TiempoOLAP =
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);


-- COMPARACIÓN DE TIEMPOS


SELECT
    @TiempoOLTP AS Tiempo_OLTP_us,
    @TiempoOLAP AS Tiempo_OLAP_us;
GO



/*
 EXP-BI-02
 Segunda medición: 30 repeticiones OLTP vs. OLAP
*/

SET NOCOUNT ON;

DECLARE @i INT = 1;
DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);

DECLARE @Registros BIGINT;
DECLARE @Unidades BIGINT;
DECLARE @Monto DECIMAL(18,2);

DECLARE @Resultados TABLE (
    Iteracion INT,
    BaseDatos VARCHAR(10),
    Tiempo_us BIGINT
);

-- Calentamiento inicial
SELECT
    @Registros = COUNT_BIG(*),
    @Unidades = SUM(CONVERT(BIGINT, cantidad)),
    @Monto = SUM(subtotal)
FROM BD_Cafeteria.dbo.DETALLE_PEDIDO;

SELECT
    @Registros = COUNT_BIG(*),
    @Unidades = SUM(CONVERT(BIGINT, cantidad)),
    @Monto = SUM(monto_total)
FROM Cafeteria_DM.dbo.Fact_Ventas;

-- 30 repeticiones alternadas
WHILE @i <= 30
BEGIN
    -- OLTP
    SET @Inicio = SYSDATETIME();

    SELECT
        @Registros = COUNT_BIG(*),
        @Unidades = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(subtotal)
    FROM BD_Cafeteria.dbo.DETALLE_PEDIDO;

    SET @Fin = SYSDATETIME();

    INSERT INTO @Resultados
    VALUES (
        @i, 'OLTP',
        DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin)
    );

    -- OLAP
    SET @Inicio = SYSDATETIME();

    SELECT
        @Registros = COUNT_BIG(*),
        @Unidades = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(monto_total)
    FROM Cafeteria_DM.dbo.Fact_Ventas;

    SET @Fin = SYSDATETIME();

    INSERT INTO @Resultados
    VALUES (
        @i, 'OLAP',
        DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin)
    );

    SET @i += 1;
END;

-- Resultados individuales
SELECT *
FROM @Resultados
ORDER BY Iteracion, BaseDatos;

-- Resumen estadístico
SELECT
    BaseDatos,
    COUNT(*) AS Numero_Mediciones,
    AVG(CONVERT(DECIMAL(18,2), Tiempo_us)) AS Promedio_us,
    MIN(Tiempo_us) AS Minimo_us,
    MAX(Tiempo_us) AS Maximo_us
FROM @Resultados
GROUP BY BaseDatos;
GO
