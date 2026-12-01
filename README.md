# Cafetería Aurora — Sistema POS, Inteligencia de Negocios (Power BI) & Big Data (Databricks)

![Estado del Proyecto](https://img.shields.io/badge/Estado-Finalizado-success?style=for-the-badge)
![Tecnologías](https://img.shields.io/badge/Stack-SQL_Server_%7C_Azure_SQL_%7C_Power_BI_%7C_Databricks-blue?style=for-the-badge)
![Licencia](https://img.shields.io/badge/Licencia-MIT_%2F_Académica-orange?style=for-the-badge)

> **Proyecto:** Base de Datos Avanzadas y Big Data  
> **NRC:** 26046 | **Período Académico:** 2026-2  
> **Docente:** Victor Isaac Chavez Bardales  

---

## 📌 Control de Evidencias y Metadatos de Entrega (Capítulo V)

* **URL del Repositorio:** [https://github.com/Reydiaz324/Cafeteria-Aurora-BI](https://github.com/Reydiaz324/Cafeteria-Aurora-BI)
* **Rama Principal:** `main`
* **Etiqueta / Tag de Versión Final:** `v1.0-final`
* **Fecha de Entrega:** 26 de noviembre de 2026



---



## 👥 Integrantes del Equipo

* **Aranda Alvarado, Anderson Leithon** (100%)

* **Becerra Chombo, Luis Alfredo** (100%)

* **Diaz Rossello, Angel Enrrique** (100%)

* **Navarro Barrueto, Johann Roberto** (100%)

* **Soto Principe, Gerson Manuel** (100%)



---



## 📋 Descripción del Proyecto

El proyecto **Cafetería Aurora** es una solución integral de ingeniería que articula:

1. **Solución 1 — Sistema Transaccional (OLTP):** Punto de Venta (POS) y control de inventario desarrollado en **C# (Windows Forms / .NET Framework 4.7.2)** y app móvil en Kotlin/Jetpack Compose con base de datos en **SQL Server / Azure SQL Database** normalizada en 3FN.

2. **Solución 2 — Solución de Inteligencia de Negocios (BI):** Data Mart dimensional (**Star Schema / Modelo Estrella**) denominado `Cafeteria_DM`, alimentado por un pipeline ETL automatizado en T-SQL (`sql/V3_DATA_MART_ETL.sql` y `sql/AZURE_CAFETERIA_DM_ETL.sql`), conectado a un **Dashboard Analítico e Interactivo en Power BI**.

3. **Solución 3 — Solución Big Data (Databricks + Apache Spark):** Pipeline en **PySpark** sobre **Unity Catalog Volumes** y **Delta Lake** bajo arquitectura **Medallion** (capas Bronze, Silver y Gold) con dashboard analítico en Databricks, consultas en **Genie** y evaluación de **10 experimentos individuales (`BI-01` a `BI-05` y `BD-01` a `BD-05`)**.

4. **Módulo de Seguridad y Auditoría:** Autenticación por roles con hash SHA2-256, usuario con permisos DDL restringidos (`usr_desarrollador` / `usr_app_cafeteria`) y trigger de auditoría DDL a nivel de base de datos.



---



## 🔒 Declaración Ética y Privacidad de Datos (Alineación ABET SO 6)

En cumplimiento estricto con las políticas de tratamiento ético, legal y seguro de la información:

* **Datos 100% Sintéticos / Anónimos:** Todos los registros de clientes, números de teléfono y números de DNI incluidos en los scripts son ficticios (*Mock Data* con fines exclusivamente educativos y de prueba). No se utilizan datos de personas reales.

* **Cero Credenciales Sensibles en Código:** El archivo `App.config` y los scripts SQL han sido sanitizados para operar de forma segura en entornos locales (`.\SQLEXPRESS`) mediante autenticación integrada de Windows, sin exponer contraseñas ni cadenas de producción de la nube.



---



## 🛠️ Dependencias y Requisitos de Software

Para reproducir ambas soluciones y el experimento, se requiere el siguiente entorno:



| Software / Dependencia | Versión Requerida | Propósito |

| :--- | :--- | :--- |

| **Microsoft SQL Server** | 2019 / 2022 o Express (`.\SQLEXPRESS`) | Motor de base de datos transaccional (OLTP) y analítica (Data Mart OLAP) |

| **SQL Server Management Studio (SSMS)** | v18.x / v19.x o superior | Administración, ejecución de scripts y validación DDL/ETL |

| **Visual Studio** | 2019 / 2022 (Community o Professional) | Entorno de desarrollo para la aplicación POS de escritorio en C# |

| **.NET Framework SDK** | v4.7.2 | Framework de compilación y ejecución de la aplicación Windows Forms |

| **Microsoft Power BI Desktop** | 2024 o superior | Modelado dimensional, medidas DAX y Dashboard interactivo |



---



## 🏗️ Arquitectura de la Solución



```

[ Solución 1: Punto de Venta C# POS ] 

                │

                ▼ (Transacciones en tiempo real)

    [ BD_Cafeteria (OLTP) ] ── (14 tablas normalizadas en 3FN)

                │

                ▼ (Pipeline ETL: V3_DATA_MART_ETL.sql - Experimento)

    [ Cafeteria_DM (OLAP) ] ── (Modelo Estrella: Fact_Ventas + 5 Dimensiones)

                │

                ▼ (Consultas analíticas y Cross-Filtering)

[ Solución 2: Power BI Desktop Dashboard ] ── (KPIs de Ventas, Rotación y Turnos)

```



---



## 📂 Estructura del Repositorio



```text

├── CAFETERIA/                  # SOLUCIÓN 1: Aplicación de Escritorio en C# (.NET Framework 4.7.2)

│   └── guicafeteria/

│       ├── guicafeteria.sln    # Archivo de solución de Visual Studio

│       ├── FormPanel.cs        # Menú principal y navegación de módulos

│       ├── Pedido.cs           # Pantalla de ventas (POS), cálculo de carrito y emisión de tickets

│       ├── FrmEncargado.cs     # Módulo de administración, inventario y catálogo

│       ├── FrmLoginEncargado.cs# Formulario de autenticación

│       └── App.config          # Configuración de cadena de conexión sanitizada (Local .\SQLEXPRESS)

├── Cafeteria_Aurora_App/       # SOLUCIÓN 1: Aplicación Móvil Android (Kotlin / Jetpack Compose)

│   ├── app/                    # Código fuente UI, pantallas de cliente y panel administrador

│   ├── gradle/                 # Gradle Wrapper para compilación en Android Studio

│   └── README_APP_MOVIL.md     # Guía de instalación y credenciales de prueba

├── powerbi/                    # SOLUCIÓN 2: Inteligencia de Negocios y Tablero Analítico
│   └── Cafeteria_Aurora_Dashboard.pbix # Dashboard interactivo (Ticket Promedio corregido con id_pedido_original)

├── databricks/                 # SOLUCIÓN 3: Notebooks PySpark (Databricks Medallion & CSVs fuente)
│   ├── README.md               # Guía de los artefactos Big Data y enlace a experimentos
│   ├── 01_Carga_Datos_Cafeteria 2026.ipynb # Ingesta, EDA, limpieza, Medallion (Bronze/Silver/Gold) y gráficos
│   └── Big_Data_Cafeteria/     # 8 archivos CSV operacionales cargados a Unity Catalog Volumes
│
├── experimentos/               # CARPETA DE EXPERIMENTOS SEPARADA POR ENFOQUE (BI vs. Big Data)
│   ├── README.md               # Índice maestro de experimentos BI y Big Data
│   ├── bi/                     # Scripts de ampliación (100K/1M) y evaluación (EXP-BI-01 a EXP-BI-05)
│   └── big_data/               # Notebook EXP-BD-1-5.ipynb (EXP-BD-01 a EXP-BD-05) y guía de pruebas
│
├── evidencias/                 # TODAS LAS EVIDENCIAS DEL PROYECTO (Capturas, Benchmarks y Logs)
│   ├── README.md               # Índice maestro de evidencias (E-01 a E-27)
│   ├── 01_bi_arquitectura_etl/ # Tablas OLTP, modelo estrella, arquitectura, Job Agent, ETL y Power BI
│   ├── 02_experimentos_bi/     # Capturas de experimentos EXP-BI-01 a EXP-BI-05 en SSMS (E23–E27)
│   ├── 03_big_data_databricks/ # Arquitectura, EDA PySpark, Medallion (Bronze/Silver/Gold), AI/BI y Genie
│   ├── 04_experimentos_big_data/ # Capturas de experimentos EXP-BD-01 a EXP-BD-05 (E18–E22)
│   └── 05_logs_y_validaciones/ # Salida real de KPIs en Cafeteria_DM y matriz de conciliación

├── datos/                      # DATASET DIMENSIONAL LIMPIO EN CSV (Cafeteria_DM)
│   ├── README.md               # Ficha técnica y declaración ética de datos sintéticos
│   ├── Fact_Ventas.csv         # 9,357 líneas de venta (S/ 131,572.50; 5,500 pedidos)
│   ├── Dim_Cliente.csv         # 4,300 clientes sintéticos
│   ├── Dim_Producto.csv        # 22 productos desnormalizados con categoría
│   ├── Dim_Empleado.csv        # 5 empleados (sin DNI ni sueldo)
│   ├── Dim_MetodoPago.csv      # 5 métodos de pago normalizados
│   └── Dim_Tiempo.csv          # 289 fechas operativas (Ene–Oct 2026)

├── docs/                       # DOCUMENTACIÓN FINAL, COMPETENCIAS Y MANUALES DE REPLICACIÓN
│   ├── Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.docx          # Informe final completo del proyecto (Word)
│   ├── Informe_Proyecto_Final_Cafeteria_Aurora_FINAL.pdf           # Informe final completo del proyecto (PDF - 152 págs.)
│   ├── EF_Informe_Medicion_BASAV__.docx                            # Informe de Medición de Competencias RE6 — Grupo 7 (Word)
│   ├── EF_Informe_Medicion_BASAV__.pdf                             # Informe de Medición de Competencias RE6 — Grupo 7 (PDF - 3 págs.)
│   ├── Guia_Explicativa_Integral_Cafeteria_Aurora.docx             # Guía explicativa integral del proyecto con estilo UPN (Word)
│   ├── Guia_Explicativa_Integral_Cafeteria_Aurora.pdf              # Guía explicativa integral del proyecto con estilo UPN (PDF - 16 págs.)
│   ├── 01_Manual_Replicacion_BI_Cafeteria_Aurora.docx              # Guía paso a paso: SQL Server, ETL, Power BI, Azure SQL y POS
│   └── 02_Manual_Replicacion_BigData_Cafeteria_Aurora.docx         # Guía paso a paso: Databricks, PySpark, Medallion, AI/BI y Genie

├── sql/                        # SCRIPTS DE BASE DE DATOS Y PIPELINE ETL (PRIORIZADOS)
│   ├── CAFETERIA_SCRIPT_OLTP.sql      # [PRIORIDAD] Esquema transaccional OLTP (BD_Cafeteria)
│   ├── Cafeteria_DM_SQLServer2022.sql # [PRIORIDAD] Modelo Estrella analítico (Cafeteria_DM)
│   ├── ETL_PROCESO_ALMACENADO.sql     # [PRIORIDAD] Procedimiento usp_ETL_CargaCompleta con validaciones
│   ├── AZURE_CAFETERIA_DM_ETL.sql     # Despliegue Data Mart y Elastic Query ETL en Azure SQL Database
│   ├── POBLAR_DATASET_MASIVO.sql      # Dataset de 4,300 clientes, 5,500 pedidos y 9,357 líneas históricas
│   ├── BD_CAFETERIA.sql               # Script base transaccional alternativo
│   ├── V2_ROLES_USUARIOS.sql          # Gestión de roles, usuarios con hash SHA2-256 y SP de Login
│   ├── V3_DATA_MART_ETL.sql           # Pipeline ETL T-SQL complementario
│   ├── V4_USUARIO_DESARROLLADOR.sql   # Perfil DDL restringido (sin permisos de DROP DATABASE)
│   └── V5_AUDITORIA_DDL.sql           # Trigger DDL de auditoría y tabla LOG_AUDITORIA_DDL
├── .gitignore                  # Exclusión de binarios, .vs/, compilados y archivos temporales

└── README.md                   # Documentación técnica y guía de reproducción

```



---



## 🚀 Guía de Despliegue y Ejecución Paso a Paso



### Paso 1: Configurar la Base de Datos Transaccional (OLTP)

1. Abrir **SQL Server Management Studio (SSMS)** y conectarse a la instancia local (`.\SQLEXPRESS`).

2. Abrir y ejecutar los scripts SQL en el siguiente orden estricto:

   ```sql

   -- 1. Crear la base de datos relacional y poblar datos semilla iniciales

   sql/BD_CAFETERIA.sql



   -- 2. Configurar la seguridad basada en roles y hashes de autenticación

   sql/V2_ROLES_USUARIOS.sql

   ```



### Paso 2: Ejecutar la Solución 1 (Aplicación POS en C#)

1. Abrir el archivo `CAFETERIA/guicafeteria/guicafeteria.sln` en **Visual Studio**.

2. Verificar que `App.config` apunte a la instancia local:

   ```xml

   <add name="guicafeteria.Properties.Settings.BD_CafeteriaConnectionString"

        connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=BD_Cafeteria;Integrated Security=True;TrustServerCertificate=True" 

        providerName="System.Data.SqlClient" />

   ```

3. Presionar `F5` o seleccionar **Iniciar**.

4. La aplicación cargará el formulario principal (`FormPanel`). Desde allí:

   * Acceder a **Pedido** para realizar ventas y emitir comprobantes.

   * Acceder a **Encargado** para gestionar el inventario y productos.



---



### Paso 3: Reproducción del Experimento (Pipeline ETL hacia el Data Mart)

El objetivo del experimento es evaluar la transformación de datos operacionales (OLTP 3FN) a una estructura optimizada para analítica de negocios (OLAP Star Schema) mediante un proceso ETL idempotente y automatizado.



1. En **SSMS**, abrir el script `sql/V3_DATA_MART_ETL.sql`.

2. Ejecutar el script completo. Este script realiza automáticamente:

   * **Extracción (Extract):** Lee las tablas transaccionales `PEDIDO`, `DETALLE_PEDIDO`, `PRODUCTO`, `CATEGORIA`, `EMPLEADO` y `CLIENTE`.

   * **Transformación (Transform):** Desnormaliza categorías, enriquece la dimensión temporal con cálculo de trimestres y fin de semana, segmenta clientes y clasifica turnos de atención.

   * **Carga (Load):** Crea y puebla la base `Cafeteria_DM` con las dimensiones `Dim_Tiempo`, `Dim_Producto`, `Dim_Empleado`, `Dim_Cliente`, `Dim_MetodoPago` y la tabla de hechos `Fact_Ventas`.

3. Validar el resultado del experimento ejecutando una consulta analítica en `Cafeteria_DM`:

   ```sql
   USE Cafeteria_DM
   SELECT 
       p.nombre_producto,
       t.nombre_mes,
       SUM(f.cantidad) AS total_unidades,
       SUM(f.monto_total) AS total_ingresos
   FROM Fact_Ventas f
   INNER JOIN Dim_Producto p ON f.id_producto_sk = p.id_producto_sk
   INNER JOIN Dim_Tiempo t ON f.id_tiempo_sk = t.id_tiempo_sk
   GROUP BY p.nombre_producto, t.nombre_mes
   ORDER BY total_ingresos DESC
   ```



---



### Paso 4: Ejecutar la Solución 2 (Dashboard en Power BI)

1. Abrir **Power BI Desktop**.

2. Seleccionar **Obtener Datos** > **SQL Server Database**:

   * **Servidor:** `.\SQLEXPRESS`

   * **Base de datos:** `Cafeteria_DM`

   * **Modo de conectividad:** Importar

3. Cargar las tablas del Modelo Estrella: `Fact_Ventas`, `Dim_Tiempo`, `Dim_Producto`, `Dim_Empleado`, `Dim_Cliente`, `Dim_MetodoPago`.

4. En la vista de **Modelo**, verificar las relaciones `1 a Varios (1:*)` con dirección de filtro cruzado única desde cada dimensión hacia `Fact_Ventas`.

5. Visualizar las métricas clave:

   * **Ingresos Totales (S/):** `SUM(Fact_Ventas[monto_total])`
   * **Ticket Promedio:** `DIVIDE([Ingresos Totales], DISTINCTCOUNT(Fact_Ventas[id_pedido_original]))`
   * **Unidades Vendidas:** `SUM(Fact_Ventas[cantidad])`
   * **Ventas por Turno:** Comparación de ingresos entre Mañana y Tarde.



---



### Paso 5: Verificación de Seguridad y Auditoría DDL

1. Ejecutar el script `sql/V5_AUDITORIA_DDL.sql` en `BD_Cafeteria`.

2. Probar el disparador de auditoría realizando un cambio de estructura controlado:

   ```sql

   -- Crear una tabla temporal de prueba

   CREATE TABLE dbo.TEST_AUDIT (id INT)

   DROP TABLE dbo.TEST_AUDIT



   -- Consultar el registro de auditoría capturado en tiempo real

   SELECT * FROM dbo.LOG_AUDITORIA_DDL ORDER BY fecha_evento DESC

   ```



---



## 📊 Modelo Estrella (Star Schema)



* **Tabla de Hechos:**

  * `Fact_Ventas`: Almacena métricas cuantitativas (`monto_total`, `cantidad`), la dimensión degenerada `id_pedido_original` y las claves subrogadas (`id_tiempo_sk`, `id_producto_sk`, `id_empleado_sk`, `id_cliente_sk`, `id_metodo_pago_sk`).

* **Dimensiones:**

  * `Dim_Tiempo`: Fecha, año, mes, nombre de mes, día y día de la semana (`id_tiempo_sk` en formato `AAAAMMDD`).
  * `Dim_Producto`: Nombre, categoría desnormalizada y precio de lista (`precio_unitario`).
  * `Dim_Empleado`: Nombre del barista/encargado, cargo y turno asignado (Mañana/Tarde).
  * `Dim_Cliente`: Nombre completo y teléfono (`'Sin teléfono'` ante nulos).
  * `Dim_MetodoPago`: Clasificación por método de pago (`Yape`, `Plin`, `Tarjeta Débito`, `Tarjeta Crédito`, `Efectivo`).



---



## 📄 Licencia

Este proyecto se distribuye bajo la licencia **MIT License** con fines estrictamente académicos para el curso de **Base de Datos Avanzadas y Big Data (Período 2026-2)**.

