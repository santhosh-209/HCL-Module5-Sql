create database OnlineRetailStore;

use OnlineRetailStore;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');

INSERT INTO Orders VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);

SELECT O.OrderID,C.CustomerName,C.City,O.Amount FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;

SELECT C.CustomerID,C.CustomerName,C.City FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

SELECT C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    COALESCE(SUM(O.Amount), 0) AS TotalSpent
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName;