-- =============================================
-- PROYECTO: RetailPro
-- PRE-ENTREGA 4: CONSULTAS SQL DE NEGOCIO
-- Título: Extrayendo métricas clave con SQL
-- =============================================

-- Creación de la base de datos
CREATE DATABASE Ventas_Tech_DB;
GO

-- Selección de la base de datos
USE Ventas_Tech_DB;
GO


-- =============================================
-- CONSULTA 1: RESUMEN EJECUTIVO MENSUAL
-- =============================================

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- =============================================
-- CONSULTA 2: RANKING DE PRODUCTOS
-- =============================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- =============================================
-- CONSULTA 3: CLIENTES RECURRENTES
-- =============================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- =============================================
-- CONSULTA 4: PRODUCTOS POR ENCIMA O POR DEBAJO DEL PROMEDIO
-- =============================================

WITH facturacion_productos AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_productos
        ) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_productos;

-- =============================================
-- HALLAZGOS DEL ANALISIS
-- =============================================

-- 1. El producto 1 lidera la facturacion con un total de $3.600,
-- representando aproximadamente el 55,86% de la facturacion total.

-- 2. El producto 2 fue el que mas unidades vendio, con 13 unidades,
-- pero genero solamente $364 de facturacion.

-- 3. Se identificaron 5 clientes recurrentes, cada uno con 2 pedidos.
-- El cliente 1 fue el que mas gasto, con un total de $2.640.