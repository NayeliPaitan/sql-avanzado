-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Avanzado
--  Tema: Stored Procedures
-- ============================================================
USE hospital_db;

-- EJERCICIO 1
-- Crea un procedimiento llamado `sp_citas_por_medico`
-- que reciba el id del médico y devuelva todas sus citas completadas.
-- Escribe tu solución aquí:



-- EJERCICIO 2
-- Crea un procedimiento `sp_resumen_medico` que reciba el id del médico
-- y devuelva: total de citas, citas completadas, canceladas y total recaudado.
-- Escribe tu solución aquí:



-- EJERCICIO 3
-- Crea un procedimiento `sp_registrar_cita` que reciba:
-- paciente_id, medico_id, fecha, motivo, costo
-- e inserte la cita. Si el médico no está activo, lanzar un error con SIGNAL.
-- Escribe tu solución aquí:



-- EJERCICIO 4
-- Crea un procedimiento `sp_actualizar_stock`
-- que reciba medicamento_id y cantidad_usada,
-- y descuente del stock. Si el stock resultante es negativo, lanzar error.
-- Escribe tu solución aquí:



-- EJERCICIO 5
-- Crea un procedimiento `sp_pacientes_por_ciudad`
-- que reciba ciudad (con valor por defecto 'Lima')
-- y retorne los pacientes de esa ciudad.
-- Escribe tu solución aquí:



-- EJERCICIO 6
-- Crea un procedimiento `sp_top_medicos`
-- que reciba un número N y retorne los N médicos con más citas completadas.
-- Escribe tu solución aquí:
