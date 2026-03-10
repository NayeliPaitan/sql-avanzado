# 🗄️ SQL Avanzado con MySQL

> Ejercicios prácticos de SQL nivel avanzado para dominar conceptos profesionales.  
> Motor: **MySQL 8+**

---

## 📁 Estructura del repositorio

```
sql-avanzado/
├── setup/
│   └── schema.sql
├── 01-stored-procedures/
│   ├── ejercicios.sql    # 6 ejercicios
│   └── soluciones.sql
├── 02-triggers/
│   ├── ejercicios.sql    # 6 ejercicios
│   └── soluciones.sql
├── 03-indices-optimizacion/
│   ├── ejercicios.sql    # 7 ejercicios
│   └── soluciones.sql
├── 04-transacciones/
│   ├── ejercicios.sql    # 5 ejercicios
│   └── soluciones.sql
├── 05-vistas-avanzadas/
│   ├── ejercicios.sql    # 6 ejercicios
│   └── soluciones.sql
└── img/
    ├── icon.ico
    └── icon.png
```

---

## 🚀 Cómo empezar

```bash
git clone https://github.com/NayeliPaitan/sql-avanzado
cd sql-avanzado
mysql -u root -p < setup/schema.sql
```

---

## 🗂️ Temas cubiertos

| # | Tema | Ejercicios | Conceptos clave |
|---|------|:---:|---|
| 01 | Stored Procedures | 6 | `CREATE PROCEDURE`, `IN/OUT`, `SIGNAL`, `DELIMITER` |
| 02 | Triggers | 6 | `BEFORE/AFTER`, `INSERT/UPDATE/DELETE`, `NEW/OLD` |
| 03 | Índices y Optimización | 7 | `CREATE INDEX`, `EXPLAIN`, índice compuesto, FULLTEXT |
| 04 | Transacciones | 5 | `START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT` |
| 05 | Vistas Avanzadas | 6 | `CREATE VIEW`, vistas sobre vistas, filtros en vistas |

---

## 🗃️ Base de datos de ejemplo

El esquema simula un **hospital**:

```
especialidades ──< medicos
pacientes      ──< citas >── medicos
citas          ──< recetas >── medicamentos
historial_cambios  (log de triggers)
```

---

## 💡 Recomendaciones

- Para Stored Procedures y Triggers usa **MySQL Workbench** o **DBeaver**.
- El playground web usa **SQLite**: los ejercicios muestran la versión MySQL en la solución y la consulta equivalente para practicar en el browser.
- Usa `EXPLAIN` para analizar el impacto real de los índices.
- Para Transacciones, provoca un error a propósito para practicar el ROLLBACK.

---

## 👤 Autor

**BlakeDev | By** [@Nayeli Paitan](https://github.com/NayeliPaitan/)
