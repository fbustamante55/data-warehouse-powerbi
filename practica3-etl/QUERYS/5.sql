CREATE DATABASE G4DW;
USE G4DW;

CREATE TABLE Trabajador_D (
    idTrabajador INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Puesto VARCHAR(50),
    Profesion VARCHAR(50),
    Distrito VARCHAR(50)
);

CREATE TABLE Proyecto_D (
    idProyecto INT PRIMARY KEY,
    nombreProyecto VARCHAR(50),
    nombreCliente VARCHAR(50),
    tipoCliente VARCHAR(50),
    distrito VARCHAR(50),
    presupuesto DECIMAL(10,2),
    descripcion VARCHAR(200)
);

CREATE TABLE Tiempo_D (
    fecha DATE PRIMARY KEY,
    mes INT,
    trimestre INT,
    año INT,
    diaSemana VARCHAR(20)
);

CREATE TABLE Herramienta_D (
    idHerramienta INT PRIMARY KEY,
    NombreHerramienta VARCHAR(50),
    Marca VARCHAR(50),
    Modelo VARCHAR(50),
    TipoHerramienta VARCHAR(50),
    cantidad INT
);

CREATE TABLE Maquinaria_D (
    idMaquinaria INT PRIMARY KEY,
    NombreMaquinaria VARCHAR(50),
    TipoMaquinaria VARCHAR(50),
    Cantidad INT
);

CREATE TABLE Producto_D (
    ID_Producto INT PRIMARY KEY,
    Nombre_Producto VARCHAR(50),
    Descripcion VARCHAR(200),
    Proveedor VARCHAR(50),
    Tipo_Proveedor VARCHAR(50),
    cantidad INT
);

CREATE TABLE Recursos_H (
    idRecursos_H INT PRIMARY KEY AUTO_INCREMENT,
    cantidad INT,
    monto DECIMAL(10,2),
    tipoRecurso VARCHAR(20),
    idTrabajador INT,
    idMaquinaria INT,
    idHerramienta INT,
    ID_Producto INT,
    fecha DATE,
    FOREIGN KEY (idTrabajador) REFERENCES Trabajador_D(idTrabajador),
    FOREIGN KEY (idMaquinaria) REFERENCES Maquinaria_D(idMaquinaria),
    FOREIGN KEY (idHerramienta) REFERENCES Herramienta_D(idHerramienta),
    FOREIGN KEY (ID_Producto) REFERENCES Producto_D(ID_Producto),
    FOREIGN KEY (fecha) REFERENCES Tiempo_D(fecha)
);