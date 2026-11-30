/*
  EXP-BI-01-1.3
  Monitoreo de memoria durante la ejecución ETL.

  INSTRUCCIONES:
  1. Abrir una ventana de consulta en SSMS y ejecutar la sección A.
  2. Mientras la sección A está tomando muestras, abrir una SEGUNDA ventana
     y ejecutar la sección B (ETL).
  3. La sección A toma 60 muestras, aproximadamente una por segundo.
  4. La tabla temporal global ##MonitoreoMemoriaETL permite consultar las
     muestras desde otra sesión mientras exista la sesión que la creó.
*/

-- A) VENTANA 1: ejecutar primero este bloque de monitoreo.
IF OBJECT_ID('tempdb..##MonitoreoMemoriaETL') IS NOT NULL
    DROP TABLE ##MonitoreoMemoriaETL;
GO

CREATE TABLE ##MonitoreoMemoriaETL (
    FechaHora DATETIME2(3),
    Memoria_MB DECIMAL(18,2)
);
GO

DECLARE @Contador INT = 0;
DECLARE @Memoria DECIMAL(18,2);

WHILE @Contador < 60
BEGIN
    SELECT
        @Memoria = physical_memory_in_use_kb / 1024.0
    FROM sys.dm_os_process_memory;

    INSERT INTO ##MonitoreoMemoriaETL (FechaHora, Memoria_MB)
    VALUES (SYSDATETIME(), @Memoria);

    WAITFOR DELAY '00:00:01';

    SET @Contador = @Contador + 1;
END;

-- Resumen estadístico al terminar las 60 muestras
SELECT
    MIN(Memoria_MB) AS Memoria_Minima_MB,
    MAX(Memoria_MB) AS Memoria_Maxima_MB,
    AVG(Memoria_MB) AS Memoria_Promedio_MB
FROM ##MonitoreoMemoriaETL;
GO

-- Detalle de todas las muestras (opcional para evidencias)
SELECT FechaHora, Memoria_MB
FROM ##MonitoreoMemoriaETL
ORDER BY FechaHora;
GO

/*
  B) VENTANA 2: ejecutar este bloque mientras la ventana 1 está monitoreando.
  No volver a ejecutar los scripts de ampliación de datos.
*/
USE Cafeteria_DM;
GO

DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);

SET @Inicio = SYSDATETIME();

EXEC dbo.usp_ETL_CargaCompleta;

SET @Fin = SYSDATETIME();

SELECT
    (SELECT COUNT(*) FROM BD_Cafeteria.dbo.DETALLE_PEDIDO) AS RegistrosOrigen,
    (SELECT COUNT(*) FROM dbo.Fact_Ventas) AS RegistrosDestino,
    (SELECT COALESCE(SUM(Subtotal), 0) FROM dbo.Fact_Ventas) AS MontoTotal,
    CASE
        WHEN (SELECT COUNT(*) FROM BD_Cafeteria.dbo.DETALLE_PEDIDO)
           = (SELECT COUNT(*) FROM dbo.Fact_Ventas)
        THEN 'CORRECTO'
        ELSE 'REVISAR'
    END AS Estado,
    DATEDIFF_BIG(MILLISECOND, @Inicio, @Fin) AS Tiempo_Total_ETL_ms,
    CAST(DATEDIFF_BIG(MILLISECOND, @Inicio, @Fin) / 1000.0 AS DECIMAL(18,3))
        AS Tiempo_Total_ETL_segundos;
GO

/*
  C) CONSULTAS DE REFERENCIA: fotografías puntuales de memoria.
  Ejecutarlas aparte; no equivalen al monitoreo de 60 muestras.
*/

-- Memoria del proceso SQL Server
SELECT
    physical_memory_in_use_kb / 1024.0 AS Memoria_SQL_Server_MB,
    locked_page_allocations_kb / 1024.0 AS Memoria_Bloqueada_MB,
    virtual_address_space_committed_kb / 1024.0
        AS Memoria_Virtual_Comprometida_MB
FROM sys.dm_os_process_memory;
GO

-- Memoria del sistema operativo
SELECT
    total_physical_memory_kb / 1024.0 AS RAM_Total_MB,
    available_physical_memory_kb / 1024.0 AS RAM_Disponible_MB,
    system_memory_state_desc AS Estado_Memoria
FROM sys.dm_os_sys_memory;
GO
