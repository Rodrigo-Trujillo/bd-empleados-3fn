CREATE DATABASE IF NOT EXISTS empresa;
USE empresa;

CREATE TABLE Departamentos (
    ID_Departamento INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Departamento VARCHAR(45) NOT NULL
);

CREATE TABLE Empleados (
    ID_Empleado INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Empleado VARCHAR(45) NOT NULL,
    Cargo VARCHAR(45) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    ID_Departamento INT NOT NULL,
    FOREIGN KEY (ID_Departamento) REFERENCES Departamentos(ID_Departamento)
);

INSERT INTO Departamentos (Nombre_Departamento) VALUES ('Ventas'), ('Sistemas');

INSERT INTO Empleados (Nombre_Empleado, Cargo, Salario, ID_Departamento) VALUES
('Ana Pérez', 'Vendedora', 2500000, 1),
('Luis Gómez', 'Desarrollador', 4500000, 2),
('Marta Ruiz', 'Gerente de ventas', 5000000, 1);

SELECT e.ID_Empleado, e.Nombre_Empleado, e.Cargo, e.Salario, d.Nombre_Departamento
FROM Empleados e
JOIN Departamentos d ON d.ID_Departamento = e.ID_Departamento;