use Northwind
go

-- Listando a todos los costumers que no sean de mexico o venezuela 
select customerID, country 
from Customers
where 
Country != 'mexico' and
Country != 'venezuela'
order by Country 
go

-- listar todos los productos cuyo precio sean -5

Select ProductID, productName, UnitPrice
from Products
where UnitPrice < 5
go

-- Mostrá una lista con el nombre del producto (ProductName) y el nombre de su categoría (CategoryName).
Select p.ProductName, c.CategoryName
from Products p
INNER JOIN Categories c ON p.CategoryID = c.CategoryID;

-- Mostrá una lista con el nombre del producto (ProductName) y el nombre del proveedor (CompanyName del proveedor que aparece en la tabla Suppliers).
Select p.ProductName, s.CompanyName
from Products p
INNER JOIN Suppliers s on p.SupplierID = s.SupplierID;

-- Mostrá una lista con el nombre completo del empleado (nombre + apellido) que atendió cada pedido (OrderID).
SELECT o.OrderID, e.FirstName + ' ' + e.LastName AS NombreEmpleado
FROM Orders o
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID;

-- Obtené una lista de todos los clientes (Customers), mostrando su nombre de compañía (CompanyName), país (Country) y ciudad (City), ordenados por país (ascendente) y luego por nombre de compañía.
SELECT CompanyName, Country, City
FROM Customers
ORDER BY Country ASC, CompanyName ASC;

-- Mostrá cuántos pedidos (Orders) ha hecho cada cliente (CustomerID). Solo mostrálos si han hecho al menos un pedido.
SELECT CustomerID, COUNT(*) AS TotalPedidos
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) > 0;



