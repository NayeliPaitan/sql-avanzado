-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Avanzado
--  Tema: Transacciones
-- ============================================================
USE hospital_db;

-- EJERCICIO 1
-- Escribe una transacción que registre una cita nueva
-- y su receta en una sola operación atómica.
-- Si algo falla, hacer ROLLBACK. Si todo va bien, COMMIT.
-- Escribe tu solución aquí:



-- EJERCICIO 2
-- Escribe una transacción que:
-- 1) Cancele una cita (UPDATE estado='cancelada')
-- 2) Registre el cambio en historial_cambios
-- Si la cita no existe, hacer ROLLBACK.
-- Escribe tu solución aquí:



-- EJERCICIO 3
-- Usa SAVEPOINT para hacer una transacción en dos etapas:
-- Etapa 1: INSERT de un nuevo paciente (SAVEPOINT sp1)
-- Etapa 2: INSERT de su primera cita
-- Si la cita falla, hacer ROLLBACK TO sp1 (conservar el paciente)
-- y luego COMMIT.
-- Escribe tu solución aquí:



-- EJERCICIO 4
-- Simula una transferencia de costo entre dos citas:
-- Resta 50 al costo de la cita id=1 y suma 50 al costo de la cita id=2.
-- Ambos cambios deben ser atómicos.
-- Escribe tu solución aquí:



-- EJERCICIO 5
-- Escribe una transacción que actualice el stock de 3 medicamentos
-- en una sola operación. Si alguno queda con stock negativo,
-- hacer ROLLBACK de toda la operación.
-- Escribe tu solución aquí:
