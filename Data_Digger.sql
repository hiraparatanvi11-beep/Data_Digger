DROP DATABASE IF EXISTS Data_Digger;
CREATE DATABASE Data_Digger;
USE Data_Digger;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

INSERT INTO Customers VALUES
(1, 'Tanvi', 'tanvi@gmail.com', 'Junagadh'),
(2, 'aryan', 'aryan@gmail.com', 'Rajkot'),
(3, 'bansi', 'bansi@gmail.com', 'Ahmedabad'),
(4, 'viral', 'viral@gmail.com', 'Surat'),
(5, 'kapil', 'kapil@gmail.com', 'Vadodara');

SELECT * FROM Customers;

UPDATE Customers SET Address = 'Mumbai' WHERE CustomerID = 2;

SELECT * FROM Customers;


DELETE FROM Customers WHERE CustomerID = 5;

SELECT * FROM Customers;

SELECT * FROM Customers WHERE Name = 'Alice';

SELECT * FROM Customers;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101, 1, '2026-12-01', 15000),
(102, 2, '2026-12-02', 25000),
(103, 3, '2026-12-03', 12000),
(104, 4, '2026-12-04', 18000),
(105, 1, '2026-12-05', 22000);

SELECT * FROM Orders;

SELECT * FROM Orders WHERE CustomerID = 1;

UPDATE Orders SET TotalAmount = 30000 WHERE OrderID = 102;

SELECT * FROM Orders;

DELETE FROM Orders WHERE OrderID = 104;

SELECT * FROM Orders;

SELECT * FROM Orders WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

SELECT MAX(TotalAmount) AS Highest_Amount FROM Orders;

SELECT MIN(TotalAmount) AS Lowest_Amount FROM Orders;

SELECT AVG(TotalAmount) AS Average_Amount FROM Orders;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products VALUES
(1, 'Laptop', 45000, 10),
(2, 'Mouse', 500, 25),
(3, 'Keyboard', 1200, 15),
(4, 'Monitor', 15000, 8),
(5, 'Headphones', 2000, 0);

SELECT * FROM Products;

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price = 600 WHERE ProductID = 2;

SELECT * FROM Products;

DELETE FROM Products WHERE Stock = 0;

SELECT * FROM Products;

SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS Maximum_Price FROM Products;

SELECT MIN(Price) AS Minimum_Price FROM Products;

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Subtotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails VALUES
(1, 101, 1, 2, 90000),
(2, 101, 2, 3, 1800),
(3, 102, 3, 2, 2400),
(4, 103, 4, 1, 15000),
(5, 103, 2, 5, 3000);

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID = 101;

SELECT SUM(Subtotal) AS Total_Revenue FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS Total_Ordered
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Ordered DESC
LIMIT 3;

SELECT ProductID, COUNT(*) AS Sales_Count FROM OrderDetails 
GROUP BY ProductID;