
-- Ing. Cristopher Larios 
-- Consulta y manipulación de datos– DML– Sesión 19.

-- HOWARD ALEXANDER DIAZ LOPEZ
-- 04-10-24

USE Northwind;

-- Ejercicio 1
--Se ha lanzado un nuevo producto llamado 'GreenTea' 
--que pertenece a la categoría con ID 1 y es suministrado 
--por el proveedor con ID 4. Este producto se envasa en cajas 
--de '12 - 250 g bags', tiene un precio de 12.50, y cuenta con 
--60 unidades en stock. Registra esta información en la base de datos

INSERT INTO Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock) 
VALUES ('GreenTea', 4, 1, '12 - 250 g bags', 12.50, 60);
GO

-- Ejercicio 2
--El precio de uno de los productos ha cambiado debido a un ajuste de mercado. 
--Actualiza el precio del producto con ID 22 para que ahora sea 25.75. 

UPDATE Products 
SET UnitPrice = 25.75 
WHERE ProductID = 22;
GO

-- Ejercicio 3
--Un cliente ha cancelado completamente una de sus órdenes antes
--de ser procesada, por lo que es necesario eliminar todos los detalles 
--asociados a esa orden. Elimina los registros de la orden con ID 10250 
--de la tabla OrderDetails. 

DELETE FROM [Order Details] 
WHERE OrderID = 10250;
GO

-- Ejercicio 4
--Genera una consulta que te permita listar los productos cuyo precio 
--sea menor a 20 y que tengan entre 10 y 50 unidades en stock. Muestra el 
--ID del producto, el nombre y el precio de cada uno. 

SELECT ProductID, ProductName, UnitPrice 
FROM Products 
WHERE UnitPrice < 20 AND UnitsInStock >= 10 AND UnitsInStock <= 50;
GO

-- Ejercicio 5
--Obtén un informe que muestre el número total de órdenes, la suma total 
--de los gastos de envío, y el gasto promedio por orden en la tabla Orders. 

SELECT COUNT(OrderID) 
AS TotalOrders, SUM(Freight) 
AS TotalFreight, AVG(Freight) 
AS AvgFreightPerOrder 
FROM Orders;
GO

-- Ejercicio 6
--Agrupa los productos según la categoría y calcula la cantidad total de 
--productos que pertenecen a cada categoría. Muestra el ID de la categoría 
--y el número de productos dentro de cada una. 

SELECT CategoryID, COUNT(ProductID) 
AS TotalProducts
FROM Products 
GROUP BY CategoryID;
GO

-- Ejercicio 7
--Calcula la cantidad de productos y el precio promedio en cada categoría de productos.
--Filtra las categorías que tienen un precio promedio superior a 20. Muestra el ID de la
--categoría y el precio promedio. 

SELECT CategoryID, AVG(UnitPrice) 
AS AvgPrice 
FROM Products 
GROUP BY CategoryID 
HAVING AVG(UnitPrice) > 20;
GO

-- Ejercicio 8
--Agrupa las órdenes según el ID de empleado que las gestionó, y muestra la suma total 
--de los gastos de envío para cada empleado. Solo muestra a aquellos empleados que hayan 
--gestionado más de 500 en total. 

SELECT EmployeeID, SUM(Freight) 
AS TotalFreight 
FROM Orders 
GROUP BY EmployeeID 
HAVING SUM(Freight) > 500;
GO

-- Ejercicio 9
--Consulta los productos en la base de datos y ordénalos primero por el ID de la categoría 
--en orden ascendente, y luego por el nombre del producto en orden descendente. Muestra el ID 
--de la categoría, el nombre del producto y su precio. 

SELECT CategoryID, ProductName, UnitPrice 
FROM Products 
ORDER BY CategoryID ASC, ProductName DESC;
GO 

-- Ejercicio 10
--Genera una lista de los pedidos, ordenando primero por la fecha de la orden en orden 
--descendente y luego por el monto de los gastos de envío en orden ascendente. Muestra el ID
--de la orden, la fecha y los gastos de envío. 

SELECT OrderID, OrderDate, Freight 
FROM Orders 
ORDER BY OrderDate DESC, Freight ASC;
GO

-- Ejercicio 11
--Enunciado: Agrupa los productos por proveedor y muestra el número de productos por cada proveedor.
--Ordena los resultados de mayor a menor cantidad de productos, 

SELECT SupplierID, 
COUNT(ProductID) 
AS TotalProducts 
FROM Products 
GROUP BY SupplierID 
ORDER BY TotalProducts DESC;
GO

-- Ejercicio 12
--Agrupa las órdenes por cliente y calcula el total de gastos de envío de cada cliente.
--Solo muestra aquellos clientes cuyo total de envío supere los 1000. Ordena los resultados
--de mayor a menor total de gastos. 

SELECT CustomerID, 
SUM(Freight) 
AS TotalFreight 
FROM Orders 
GROUP BY CustomerID 
HAVING SUM(Freight) > 1000 
ORDER BY TotalFreight DESC;
GO
