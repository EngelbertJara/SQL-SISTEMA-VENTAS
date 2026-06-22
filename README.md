# Sistema de Ventas - SQL Challenge

## 1. Descripción del Proyecto
Este proyecto consiste en el diseño, modelamiento e implementación de una base de datos relacional para un **Sistema de Ventas**. 

### ¿Qué problema resuelve?
El sistema resuelve la necesidad de centralizar, organizar y automatizar el registro de transacciones comerciales de una empresa. Permite gestionar eficientemente la información de los clientes, mantener un catálogo detallado de productos con sus respectivos precios, registrar cada venta con su respectiva fecha y asociar el detalle preciso de los artículos vendidos (cantidades y montos), facilitando la generación de reportes estratégicos para la toma de decisiones.

## 2. Tecnologías Utilizadas
* **PostgreSQL:** Motor de base de datos relacional utilizado para el almacenamiento y la gestión de los datos.
* **SQL (Structured Query Language):** Lenguaje empleado para la definición de estructuras (DDL), inserción de registros de prueba (DML) y consultas avanzadas de analítica (DQL).

## 3. Instrucciones de Uso

Para desplegar y probar este proyecto en tu entorno local (utilizando herramientas como DBeaver, pgAdmin o la terminal de PostgreSQL), ejecuta los scripts en el siguiente orden estricto:

1. **Ejecutar `schema.sql`:** Este script limpia el entorno y crea la estructura de las tablas (`clientes`, `productos`, `ventas` y `detalle_venta`) aplicando restricciones de integridad (llaves primarias, foráneas y validaciones `CHECK`).
2. **Ejecutar `seed.sql`:** Este script poblará las tablas con datos iniciales de prueba (clientes ficticios, catálogo de productos y transacciones de ejemplo) para poder realizar simulaciones.
3. **Ejecutar `report.sql`:** Este script contiene las consultas analíticas del negocio (agrupaciones, filtros de fechas, cálculos de totales y ordenamientos) para obtener los reportes requeridos.

## 4. Diagrama ER en Mermaid

```mermaid
erDiagram
    clientes {
        int id_cliente PK
        varchar nombre
        varchar email
    }
    productos {
        int id_producto PK
        varchar nombre
        numeric precio
    }
    ventas {
        int id_venta PK
        date fecha
        int id_cliente FK
    }
    detalle_venta {
        int id_detalle PK
        int id_venta FK
        int id_producto FK
        int cantidad
    }

    clientes ||--o{ ventas : "realiza"
    ventas ||--|{ detalle_venta : "contiene"
    productos ||--o{ detalle_venta : "es_vendido_en"