-- Howard Alexander Diaz Lopez
-- Marcos Antonio Amador Juarez 
-- Lesther Isai Boniche Largaespada
-- 3M1 SIS 
-- BASE DE DATOS 2 

create database VeterinariaBD
go

use VeterinariaBD
go

CREATE TABLE Veterinarios (
    IdVeterinario INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Especialidad VARCHAR(50)
);

CREATE TABLE Mascotas (
    IdMascota INT PRIMARY KEY IDENTITY(1,1), 
    IdDueño INT NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Especie VARCHAR(50),
    Raza VARCHAR(50),
    FechaNacimiento DATE,
    FOREIGN KEY (IdDueño) REFERENCES Dueños(IdDueño)
);


CREATE TABLE Dueños (
    IdDueño INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido VARCHAR(50),
    Direccion VARCHAR(100),
    Telefono VARCHAR(20)
);

CREATE TABLE Citas (
    IdCita INT PRIMARY KEY,
    IdMascota INT,
    IdVeterinario INT,
    FechaCita DATE,
    HoraCita TIME,
    MotivoCita VARCHAR(100),
    FOREIGN KEY (IdMascota) REFERENCES Mascotas(IdMascota),
    FOREIGN KEY (IdVeterinario) REFERENCES Veterinarios(IdVeterinario)
);

CREATE TABLE Atenciones (
    IdAtencion INT PRIMARY KEY,
    IdCita INT,
    FechaAtencion DATE,
    HoraAtencion TIME,
    Diagnostico VARCHAR(100),
    Tratamiento VARCHAR(100),
    FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
);

CREATE TABLE Medicamentos (
    IdMedicamento INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Descripcion VARCHAR(100),
    Precio DECIMAL(10, 2)
);

CREATE TABLE Recetas (
    IdReceta INT PRIMARY KEY,
    IdAtencion INT,
    IdMedicamento INT,
    Cantidad INT,
    FOREIGN KEY (IdAtencion) REFERENCES Atenciones(IdAtencion),
    FOREIGN KEY (IdMedicamento) REFERENCES Medicamentos(IdMedicamento)
);

CREATE TABLE Pagos (
    IdPago INT PRIMARY KEY,
    IdCita INT,
    FechaPago DATE,
    Monto DECIMAL(10, 2),
    FOREIGN KEY (IdCita) REFERENCES Citas(IdCita)
);

CREATE TABLE Historial (
    IdHistorial INT PRIMARY KEY,
    IdMascota INT,
    FechaHistorial DATE,
    Descripcion VARCHAR(100),
    FOREIGN KEY (IdMascota) REFERENCES Mascotas(IdMascota)
);

CREATE TABLE Vacunas (
    IdVacuna INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Descripcion VARCHAR(100),
    FechaAplicacion DATE
);

CREATE TABLE AplicacionesVacunas (
    IdAplicacion INT PRIMARY KEY,
    IdMascota INT,
    IdVacuna INT,
    FechaAplicacion DATE,
    FOREIGN KEY (IdMascota) REFERENCES Mascotas(IdMascota),
    FOREIGN KEY (IdVacuna) REFERENCES Vacunas(IdVacuna)
);

/*vistas*/

CREATE VIEW Dim_Veterinarios AS
SELECT 
    IdVeterinario,
    Nombre,
    Apellido,
    Especialidad
FROM 
    Veterinarios;


CREATE VIEW Dim_Mascotas AS
SELECT 
    IdMascota,
    Nombre,
    Especie,
    Raza,
    FechaNacimiento
FROM 
    Mascotas;


	CREATE VIEW Dim_Fecha AS
SELECT 
    FechaCita,
    YEAR(FechaCita) AS Anio,
    MONTH(FechaCita) AS Mes,
    DAY(FechaCita) AS Dia
FROM 
    Citas;


	CREATE VIEW Dim_Hora AS
SELECT 
    HoraCita,
    DATEPART(hour, HoraCita) AS Hora,
    DATEPART(minute, HoraCita) AS Minuto
FROM 
    Citas;

--tabla factual
	CREATE VIEW Fact_Atenciones AS
SELECT 
    C.IdCita,
    V.IdVeterinario,
    M.IdMascota,
    C.FechaCita,
    C.HoraCita,
    COUNT(A.IdAtencion) AS NumAtenciones,
    SUM(R.Cantidad * Me.Precio) AS TotalVentas,
    COUNT(DISTINCT A.Diagnostico) AS NumDiagnosticos,
    COUNT(DISTINCT R.IdReceta) AS NumRecetas
FROM 
    Citas C
INNER JOIN 
    Veterinarios V ON C.IdVeterinario = V.IdVeterinario
INNER JOIN 
    Mascotas M ON C.IdMascota = M.IdMascota
INNER JOIN 
    Atenciones A ON C.IdCita = A.IdCita
LEFT JOIN 
    Recetas R ON A.IdAtencion = R.IdAtencion
LEFT JOIN 
    Medicamentos Me ON R.IdMedicamento = Me.IdMedicamento
GROUP BY 
    C.IdCita,
    V.IdVeterinario,
    M.IdMascota,
    C.FechaCita,
    C.HoraCita;
