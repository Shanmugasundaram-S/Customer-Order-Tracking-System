-- Module 5: SQL & Database
-- Use Case: Customer Order Tracking System
-- Based on the Module-wise Assignment Questions document.

-- 1. Create tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 2. Insert the given sample data
INSERT INTO Customers (CustomerID, CustomerName, City) VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount) VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);

-- Task 1: Active Orders (INNER JOIN)
-- Display each placed order with customer name, city, and amount.
SELECT
    o.OrderID,
    c.CustomerName,
    c.City,
    o.Amount
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID
ORDER BY o.OrderID;

-- Task 2: Inactive Customers (LEFT JOIN)
-- Find customers who have never placed an order.
SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL
ORDER BY c.CustomerID;

-- Task 3: Customer Spending Summary (LEFT JOIN + GROUP BY)
-- COALESCE converts NULL totals to 0 for customers with no orders.
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Amount), 0) AS TotalAmountSpent
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName
ORDER BY c.CustomerID;
