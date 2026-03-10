-- ============================================================
--  BlakeDev - By Nayeli Paitan | SQL Avanzado con MySQL
--  Archivo: schema.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE especialidades (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nombre  VARCHAR(80) NOT NULL
);

CREATE TABLE medicos (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    email            VARCHAR(100) UNIQUE NOT NULL,
    especialidad_id  INT,
    salario          DECIMAL(10,2),
    fecha_ingreso    DATE,
    activo           BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (especialidad_id) REFERENCES especialidades(id)
);

CREATE TABLE pacientes (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    email           VARCHAR(100),
    telefono        VARCHAR(20),
    ciudad          VARCHAR(50)
);

CREATE TABLE citas (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id  INT NOT NULL,
    medico_id    INT NOT NULL,
    fecha        DATETIME NOT NULL,
    estado       ENUM('programada','completada','cancelada') DEFAULT 'programada',
    motivo       VARCHAR(200),
    costo        DECIMAL(8,2) DEFAULT 0,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
    FOREIGN KEY (medico_id)   REFERENCES medicos(id)
);

CREATE TABLE medicamentos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    precio_unit DECIMAL(8,2) NOT NULL,
    stock       INT DEFAULT 0
);

CREATE TABLE recetas (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    cita_id        INT NOT NULL,
    medicamento_id INT NOT NULL,
    cantidad       INT NOT NULL,
    indicaciones   VARCHAR(200),
    FOREIGN KEY (cita_id)        REFERENCES citas(id),
    FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
);

CREATE TABLE historial_cambios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    tabla       VARCHAR(50),
    operacion   VARCHAR(10),
    registro_id INT,
    detalle     TEXT,
    fecha       DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ─── DATOS ───
INSERT INTO especialidades (nombre) VALUES
    ('Cardiología'),('Pediatría'),('Neurología'),('Traumatología'),('Dermatología');

INSERT INTO medicos (nombre, email, especialidad_id, salario, fecha_ingreso) VALUES
    ('Dr. Carlos Ríos',   'crios@hosp.com',   1, 12000, '2018-03-01'),
    ('Dra. Ana Vargas',   'avargas@hosp.com', 2, 11000, '2019-07-15'),
    ('Dr. Luis Mendoza',  'lmendoza@hosp.com',3, 13500, '2017-01-20'),
    ('Dra. María Soto',   'msoto@hosp.com',   1, 11500, '2020-05-10'),
    ('Dr. Pedro Flores',  'pflores@hosp.com', 4, 10500, '2021-02-28'),
    ('Dra. Rosa Castro',  'rcastro@hosp.com', 2, 10800, '2020-11-01'),
    ('Dr. Jorge Ponce',   'jponce@hosp.com',  5,  9800, '2022-04-15'),
    ('Dra. Elena Torres', 'etorres@hosp.com', 3, 14000, '2016-08-01');

INSERT INTO pacientes (nombre, fecha_nacimiento, email, telefono, ciudad) VALUES
    ('Laura Díaz',   '1985-04-12','laura@mail.com',  '987001001','Lima'),
    ('Marco Ruiz',   '1990-08-23','marco@mail.com',  '987001002','Cusco'),
    ('Isabel Mora',  '1978-11-05','isabel@mail.com', '987001003','Lima'),
    ('David Vega',   '2000-02-14','david@mail.com',  '987001004','Arequipa'),
    ('Sofía Lara',   '1995-06-30','sofia@mail.com',  '987001005','Lima'),
    ('Andrés Ramos', '1965-09-18','andres@mail.com', '987001006','Trujillo'),
    ('Carmen Pino',  '1988-12-01','carmen@mail.com', '987001007','Lima'),
    ('Rafael Cruz',  '1972-03-25','rafael@mail.com', '987001008','Arequipa'),
    ('Valeria León', '2005-07-11','valeria@mail.com','987001009','Lima'),
    ('Hugo Salas',   '1958-01-30','hugo@mail.com',   '987001010','Cusco');

INSERT INTO citas (paciente_id, medico_id, fecha, estado, motivo, costo) VALUES
    (1,1,'2024-01-10 09:00','completada','Control cardiaco',150),
    (2,3,'2024-01-12 10:30','completada','Dolor de cabeza',180),
    (3,1,'2024-01-15 08:00','completada','Revisión presión',150),
    (4,2,'2024-01-18 11:00','completada','Control pediátrico',120),
    (5,7,'2024-01-22 16:00','cancelada','Revisión piel',100),
    (6,5,'2024-02-01 09:30','completada','Dolor rodilla',200),
    (7,4,'2024-02-05 10:00','completada','Arritmia',160),
    (8,8,'2024-02-08 14:00','completada','Migraña crónica',190),
    (9,2,'2024-02-14 11:30','completada','Vacunación',80),
    (10,1,'2024-02-20 08:30','completada','Post operatorio',170),
    (1,4,'2024-03-05 09:00','completada','Seguimiento cardiaco',155),
    (3,8,'2024-03-10 10:00','completada','Dolor de cabeza',185),
    (5,7,'2024-03-15 15:00','completada','Acné',110),
    (2,5,'2024-03-20 09:30','programada','Fractura seguimiento',200),
    (6,1,'2024-03-25 08:00','completada','Control cardiaco',150),
    (7,3,'2024-04-02 11:00','completada','Convulsiones',200),
    (4,6,'2024-04-08 10:30','completada','Fiebre',90),
    (8,4,'2024-04-15 09:00','cancelada','Control cardiaco',150),
    (9,7,'2024-04-20 16:00','completada','Dermatitis',115),
    (10,8,'2024-04-25 14:00','completada','Seguimiento neurológico',195);

INSERT INTO medicamentos (nombre, precio_unit, stock) VALUES
    ('Aspirina 100mg',5,500),('Losartán 50mg',12,300),
    ('Atorvastatina 20mg',18,250),('Paracetamol 500mg',3.5,800),
    ('Ibuprofeno 400mg',6,600),('Amoxicilina 500mg',15,400),
    ('Omeprazol 20mg',8,350),('Metformina 850mg',10,300);

INSERT INTO recetas (cita_id, medicamento_id, cantidad, indicaciones) VALUES
    (1,1,30,'1 tableta diaria'),(1,2,30,'1 tableta en la mañana'),
    (2,5,20,'1 cada 8 horas'),(3,2,60,'1 diaria en ayunas'),
    (3,3,30,'1 en la noche'),(4,4,10,'1 cada 6 horas si hay fiebre'),
    (6,5,30,'1 cada 12 horas'),(7,1,30,'1 diaria'),
    (8,5,20,'1 cada 8 horas'),(9,4,5,'1 si necesario'),
    (10,2,30,'1 diaria'),(11,1,30,'1 diaria'),
    (11,3,30,'1 en la noche'),(13,7,15,'1 en ayunas');
