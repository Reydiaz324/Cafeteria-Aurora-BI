
/* 
   EXP-BI-04
   EVALUACION DEL EFECTO DE LOS INDICES EN EL RENDIMIENTO
   Proyecto: Cafeteria Aurora
 

   OBJETIVO:
   Comparar el rendimiento de consultas antes y despues
   de crear indices no agrupados.

   PEDIDO DE PRUEBA: 437212
   REPETICIONES: 500 por consulta y escenario

*/

SET NOCOUNT ON;


-- 0. PREPARAR TABLA TEMPORAL PARA LOS RESULTADOS

IF OBJECT_ID('tempdb..#Resultados_EXP_BI_04') IS NOT NULL
    DROP TABLE #Resultados_EXP_BI_04;

CREATE TABLE #Resultados_EXP_BI_04
(
    Escenario VARCHAR(30),
    Base_Datos VARCHAR(10),
    Repeticiones INT,
    Tiempo_Total_Microsegundos BIGINT,
    Promedio_Microsegundos DECIMAL(18,2),
    Promedio_Milisegundos DECIMAL(18,4),
    Registros BIGINT,
    Cantidad_Total BIGINT,
    Monto_Total DECIMAL(38,2)
);
GO


-- 1. ELIMINAR INDICES DE PRUEBA ANTERIORES
--    PARA GARANTIZAR UNA MEDICION INICIAL SIN ELLOS


USE BD_Cafeteria;
GO

IF EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_EXPBI04_DETALLE_ID_PEDIDO'
      AND object_id = OBJECT_ID('dbo.DETALLE_PEDIDO')
)
BEGIN
    DROP INDEX IX_EXPBI04_DETALLE_ID_PEDIDO
    ON dbo.DETALLE_PEDIDO;
END;
GO

USE Cafeteria_DM;
GO

IF EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_EXPBI04_FACT_ID_PEDIDO'
      AND object_id = OBJECT_ID('dbo.Fact_Ventas')
)
BEGIN
    DROP INDEX IX_EXPBI04_FACT_ID_PEDIDO
    ON dbo.Fact_Ventas;
END;
GO


-- 2. ESCENARIO A: MEDICION ANTES DE CREAR INDICES


DECLARE @Pedido INT = 437212;
DECLARE @Repeticiones INT = 500;
DECLARE @i INT;
DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);
DECLARE @Tiempo BIGINT;

DECLARE @Registros BIGINT;
DECLARE @Cantidad BIGINT;
DECLARE @Monto DECIMAL(38,2);

-- 2.1 MEDICION OLTP


SET @i = 1;

SET @Inicio = SYSDATETIME();

WHILE @i <= @Repeticiones
BEGIN
    SELECT
        @Registros = COUNT_BIG(*),
        @Cantidad = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(subtotal)
    FROM BD_Cafeteria.dbo.DETALLE_PEDIDO
    WHERE id_pedido = @Pedido;

    SET @i = @i + 1;
END;

SET @Fin = SYSDATETIME();

SET @Tiempo = DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);

INSERT INTO #Resultados_EXP_BI_04
VALUES
(
    'ANTES DE INDICES',
    'OLTP',
    @Repeticiones,
    @Tiempo,
    CAST(@Tiempo AS DECIMAL(18,2)) / @Repeticiones,
    CAST(@Tiempo AS DECIMAL(18,4)) / @Repeticiones / 1000,
    @Registros,
    @Cantidad,
    @Monto
);


-- 2.2 MEDICION OLAP


SET @i = 1;

SET @Inicio = SYSDATETIME();

WHILE @i <= @Repeticiones
BEGIN
    SELECT
        @Registros = COUNT_BIG(*),
        @Cantidad = SUM(CONVERT(BIGINT, cantidad)),
        @Monto = SUM(monto_total)
    FROM Cafeteria_DM.dbo.Fact_Ventas
    WHERE id_pedido_original = @Pedido;

    SET @i = @i + 1;
END;

SET @Fin = SYSDATETIME();

SET @Tiempo = DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin);

INSERT INTO #Resultados_EXP_BI_04
VALUES
(
    'ANTES DE INDICES',
    'OLAP',
    @Repeticiones,
    @Tiempo,
    CAST(@Tiempo AS DECIMAL(18,2)) / @Repeticiones,
    CAST(@Tiempo AS DECIMAL(18,4)) / @Repeticiones / 1000,
    @Registros,
    @Cantidad,
    @Monto
);
GO


-- 3. CREACION DE INDICE NO AGRUPADO EN OLTP


USE BD_Cafeteria;
GO

CREATE NONCLUSTERED INDEX IX_EXPBI04_DETALLE_ID_PEDIDO
ON dbo.DETALLE_PEDIDO (id_pedido)
INCLUDE (cantidad, subtotal);
GO


-- 4. CREACION DE INDICE NO AGRUPADO EN OLAP


USE Cafeteria_DM;
GO

CREATE NONCLUSTERED INDEX IX_EXPBI04_FACT_ID_PEDIDO
ON dbo.Fact_Ventas (id_pedido_original)
INCLUDE (cantidad, monto_total);
GO


-- 5. ESCENARIO B: MEDICION DESPUES DE CREAR INDICES


DECLARE @Pedido2 INT = 437212;
DECLARE @Repeticiones2 INT = 500;
DECLARE @i2 INT;
DECLARE @Inicio2 DATETIME2(7);
DECLARE @Fin2 DATETIME2(7);
DECLARE @Tiempo2 BIGINT;

DECLARE @Registros2 BIGINT;
DECLARE @Cantidad2 BIGINT;
DECLARE @Monto2 DECIMAL(38,2);

-- --------------------------
-- 5.1 MEDICION OLTP

SET @i2 = 1;

SET @Inicio2 = SYSDATETIME();

WHILE @i2 <= @Repeticiones2
BEGIN
    SELECT
        @Registros2 = COUNT_BIG(*),
        @Cantidad2 = SUM(CONVERT(BIGINT, cantidad)),
        @Monto2 = SUM(subtotal)
    FROM BD_Cafeteria.dbo.DETALLE_PEDIDO
    WHERE id_pedido = @Pedido2;

    SET @i2 = @i2 + 1;
END;

SET @Fin2 = SYSDATETIME();

SET @Tiempo2 = DATEDIFF_BIG(MICROSECOND, @Inicio2, @Fin2);

INSERT INTO #Resultados_EXP_BI_04
VALUES
(
    'DESPUES DE INDICES',
    'OLTP',
    @Repeticiones2,
    @Tiempo2,
    CAST(@Tiempo2 AS DECIMAL(18,2)) / @Repeticiones2,
    CAST(@Tiempo2 AS DECIMAL(18,4)) / @Repeticiones2 / 1000,
    @Registros2,
    @Cantidad2,
    @Monto2
);


-- 5.2 MEDICION OLAP


SET @i2 = 1;

SET @Inicio2 = SYSDATETIME();

WHILE @i2 <= @Repeticiones2
BEGIN
    SELECT
        @Registros2 = COUNT_BIG(*),
        @Cantidad2 = SUM(CONVERT(BIGINT, cantidad)),
        @Monto2 = SUM(monto_total)
    FROM Cafeteria_DM.dbo.Fact_Ventas
    WHERE id_pedido_original = @Pedido2;

    SET @i2 = @i2 + 1;
END;

SET @Fin2 = SYSDATETIME();

SET @Tiempo2 = DATEDIFF_BIG(MICROSECOND, @Inicio2, @Fin2);

INSERT INTO #Resultados_EXP_BI_04
VALUES
(
    'DESPUES DE INDICES',
    'OLAP',
    @Repeticiones2,
    @Tiempo2,
    CAST(@Tiempo2 AS DECIMAL(18,2)) / @Repeticiones2,
    CAST(@Tiempo2 AS DECIMAL(18,4)) / @Repeticiones2 / 1000,
    @Registros2,
    @Cantidad2,
    @Monto2
);
GO


-- 6. RESULTADOS GENERALES


SELECT
    Escenario,
    Base_Datos,
    Repeticiones,
    Tiempo_Total_Microsegundos,
    Promedio_Microsegundos,
    Promedio_Milisegundos,
    Registros,
    Cantidad_Total,
    Monto_Total
FROM #Resultados_EXP_BI_04
ORDER BY
    CASE
        WHEN Escenario = 'ANTES DE INDICES' THEN 1
        ELSE 2
    END,
    Base_Datos;


-- 7. COMPARACION ANTES Y DESPUES


SELECT
    A.Base_Datos,
    A.Promedio_Milisegundos AS Tiempo_Antes_ms,
    D.Promedio_Milisegundos AS Tiempo_Despues_ms,

    CAST(
        (A.Promedio_Milisegundos - D.Promedio_Milisegundos)
        / NULLIF(A.Promedio_Milisegundos, 0) * 100
        AS DECIMAL(10,2)
    ) AS Mejora_Porcentual,

    CASE
        WHEN D.Promedio_Milisegundos < A.Promedio_Milisegundos
            THEN 'MEJORA'
        WHEN D.Promedio_Milisegundos > A.Promedio_Milisegundos
            THEN 'EMPEORA'
        ELSE 'SIN CAMBIOS'
    END AS Resultado

FROM #Resultados_EXP_BI_04 A
INNER JOIN #Resultados_EXP_BI_04 D
    ON A.Base_Datos = D.Base_Datos
WHERE A.Escenario = 'ANTES DE INDICES'
  AND D.Escenario = 'DESPUES DE INDICES'
ORDER BY A.Base_Datos;


-- 8. VALIDACION DE LOS INDICES CREADOS


SELECT
    'OLTP' AS Base_Datos,
    name AS Nombre_Indice,
    type_desc AS Tipo_Indice
FROM BD_Cafeteria.sys.indexes
WHERE name = 'IX_EXPBI04_DETALLE_ID_PEDIDO'

UNION ALL

SELECT
    'OLAP',
    name,
    type_desc
FROM Cafeteria_DM.sys.indexes
WHERE name = 'IX_EXPBI04_FACT_ID_PEDIDO';


-- FIN DEL EXPERIMENTO EXP-BI-04

