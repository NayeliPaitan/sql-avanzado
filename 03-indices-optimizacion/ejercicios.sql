-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Avanzado
--  Tema: Índices y Optimización
-- ============================================================
USE hospital_db;

-- EJERCICIO 1
-- Crea un índice en la columna `fecha` de la tabla `citas`
-- para optimizar búsquedas por rango de fechas.
-- Escribe tu solución aquí:



-- EJERCICIO 2
-- Crea un índice compuesto en `citas` sobre (medico_id, estado)
-- para optimizar consultas que filtren por médico y estado.
-- Escribe tu solución aquí:



-- EJERCICIO 3
-- Usa EXPLAIN para analizar esta consulta y observa si usa índices:
-- SELECT * FROM citas WHERE medico_id = 1 AND estado = 'completada';
-- Escribe tu solución aquí:



-- EJERCICIO 4
-- Crea un índice FULLTEXT en la columna `motivo` de citas
-- para permitir búsquedas de texto.
-- Luego haz una búsqueda con MATCH...AGAINST.
-- Escribe tu solución aquí:



-- EJERCICIO 5
-- Reescribe esta consulta para que sea más eficiente,
-- evitando el uso de funciones sobre columnas indexadas:
-- SELECT * FROM citas WHERE YEAR(fecha) = 2024;
-- Escribe tu solución aquí:



-- EJERCICIO 6
-- Muestra todos los índices existentes de la tabla `citas`
-- usando SHOW INDEX.
-- Escribe tu solución aquí:



-- EJERCICIO 7
-- Crea un índice único en la tabla `medicos` sobre el campo `email`
-- si no existe ya, y explica por qué es útil.
-- Escribe tu solución aquí:
