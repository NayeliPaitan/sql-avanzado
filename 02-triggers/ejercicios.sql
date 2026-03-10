-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Avanzado
--  Tema: Triggers
-- ============================================================
USE hospital_db;

-- EJERCICIO 1
-- Crea un trigger AFTER INSERT en la tabla `citas`
-- que registre en `historial_cambios` cada nueva cita insertada,
-- guardando: tabla='citas', operacion='INSERT', registro_id=NEW.id,
-- detalle con paciente_id y medico_id.
-- Escribe tu solución aquí:



-- EJERCICIO 2
-- Crea un trigger AFTER UPDATE en `citas`
-- que registre en historial cuando el estado de una cita cambie,
-- guardando el estado anterior y el nuevo en detalle.
-- Escribe tu solución aquí:



-- EJERCICIO 3
-- Crea un trigger BEFORE DELETE en `pacientes`
-- que impida eliminar un paciente si tiene citas registradas.
-- Lanzar error con SIGNAL si tiene citas.
-- Escribe tu solución aquí:



-- EJERCICIO 4
-- Crea un trigger AFTER INSERT en `recetas`
-- que automáticamente descuente del stock del medicamento
-- la cantidad indicada en la receta.
-- Escribe tu solución aquí:



-- EJERCICIO 5
-- Crea un trigger BEFORE INSERT en `citas`
-- que automáticamente ponga en mayúsculas el campo `motivo`.
-- Escribe tu solución aquí:



-- EJERCICIO 6
-- Crea un trigger AFTER DELETE en `citas`
-- que registre en historial la cita eliminada con operacion='DELETE'.
-- Escribe tu solución aquí:
