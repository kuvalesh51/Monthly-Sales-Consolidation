CREATE DATABASE MonthlySalesDB;

USE MonthlySalesDB;

CREATE TABLE Sales_January (
    OrderID INT,
    OrderDate DATE,
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    CustomerID INT,
    StoreID INT
);

CREATE TABLE Sales_February (
    OrderID INT,
    OrderDate DATE,
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    CustomerID INT,
    StoreID INT
);

CREATE TABLE Sales_March (
    OrderID INT,
    OrderDate DATE,
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    CustomerID INT,
    StoreID INT
);

INSERT INTO Sales_January
(OrderID, OrderDate, ProductID, ProductName, Category, Quantity, UnitPrice, CustomerID, StoreID)
VALUES
(1001,'2026-01-02',101,'Laptop','Electronics',2,55000,501,1),
(1002,'2026-01-05',102,'Mouse','Accessories',5,800,502,1),
(1003,'2026-01-08',103,'Keyboard','Accessories',3,1500,503,2),
(1004,'2026-01-12',104,'Monitor','Electronics',2,12000,504,2),
(1005,'2026-01-15',105,'Printer','Electronics',1,18000,505,3),
(1006,'2026-01-18',106,'Headset','Accessories',4,2500,506,3),
(1007,'2026-01-20',107,'Webcam','Electronics',2,4500,507,1),
(1008,'2026-01-23',108,'USB Cable','Accessories',10,500,508,2),
(1009,'2026-01-26',109,'Tablet','Electronics',1,22000,509,3),
(1010,'2026-01-29',110,'Speaker','Electronics',3,3500,510,1);

INSERT INTO Sales_February
(OrderID, OrderDate, ProductID, ProductName, Category, Quantity, UnitPrice, CustomerID, StoreID)
VALUES
(1011,'2026-02-02',101,'Laptop','Electronics',1,55000,511,1),
(1012,'2026-02-05',102,'Mouse','Accessories',8,800,512,2),
(1013,'2026-02-08',103,'Keyboard','Accessories',4,1500,513,3),
(1014,'2026-02-11',104,'Monitor','Electronics',3,12000,514,1),
(1015,'2026-02-14',105,'Printer','Electronics',2,18000,515,2),
(1016,'2026-02-17',106,'Headset','Accessories',5,2500,516,3),
(1017,'2026-02-20',107,'Webcam','Electronics',3,4500,517,1),
(1018,'2026-02-23',108,'USB Cable','Accessories',12,500,518,2),
(1019,'2026-02-26',109,'Tablet','Electronics',2,22000,519,3),
(1020,'2026-02-28',110,'Speaker','Electronics',4,3500,520,1);

INSERT INTO Sales_March
(OrderID, OrderDate, ProductID, ProductName, Category, Quantity, UnitPrice, CustomerID, StoreID)
VALUES
(1021,'2026-03-02',101,'Laptop','Electronics',3,55000,521,1),
(1022,'2026-03-05',102,'Mouse','Accessories',6,800,522,2),
(1023,'2026-03-08',103,'Keyboard','Accessories',5,1500,523,3),
(1024,'2026-03-11',104,'Monitor','Electronics',2,12000,524,1),
(1025,'2026-03-14',105,'Printer','Electronics',1,18000,525,2),
(1026,'2026-03-17',106,'Headset','Accessories',7,2500,526,3),
(1027,'2026-03-20',107,'Webcam','Electronics',4,4500,527,1),
(1028,'2026-03-23',108,'USB Cable','Accessories',15,500,528,2),
(1029,'2026-03-26',109,'Tablet','Electronics',2,22000,529,3),
(1030,'2026-03-28',110,'Speaker','Electronics',5,3500,530,1),
(1030,'2026-03-28',110,'Speaker','Electronics',5,3500,530,1),
(1031,'2026-03-30',103,NULL,'Accessories',2,1500,531,2);

CREATE VIEW MonthlySales AS
SELECT
    OrderID,
    OrderDate,
    ProductID,
    ProductName,
    Category,
    Quantity,
    UnitPrice,
    CustomerID,
    StoreID,
    'January' AS SalesMonth
FROM Sales_January

UNION ALL

SELECT
    OrderID,
    OrderDate,
    ProductID,
    ProductName,
    Category,
    Quantity,
    UnitPrice,
    CustomerID,
    StoreID,
    'February' AS SalesMonth
FROM Sales_February

UNION ALL

SELECT
    OrderID,
    OrderDate,
    ProductID,
    ProductName,
    Category,
    Quantity,
    UnitPrice,
    CustomerID,
    StoreID,
    'March' AS SalesMonth
FROM Sales_March;

SELECT * FROM MonthlySales;