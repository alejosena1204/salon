-- Volcado de la base de datos de Salon Scheduler

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS services;

-- Tabla de clientes
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR(50) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL
);

-- Tabla de servicios
CREATE TABLE services (
  service_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

-- Tabla de citas
CREATE TABLE appointments (
  appointment_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id) NOT NULL,
  service_id INT REFERENCES services(service_id) NOT NULL,
  time VARCHAR(50) NOT NULL
);

-- Insertar los servicios requeridos por freeCodeCamp (puedes agregar más)
INSERT INTO services (name) VALUES 
('cut'), 
('color'), 
('perm'), 
('style'), 
('trim');