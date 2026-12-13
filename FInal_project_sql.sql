--Final Project-- 

-- Customer names and their countries
SELECT
    CompanyName,
    Country
FROM Customers
ORDER BY Country; 

-- How many customers are in each country

SELECT
    Country,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY Country
ORDER BY Total_Customers DESC; 

-- Products that cost more than $20

SELECT
    ProductName,
    UnitPrice
FROM Products
WHERE UnitPrice > 20
ORDER BY UnitPrice DESC;

-- Connect customers to what their orders are 

SELECT
    Customers.CompanyName,
    Orders.OrderID,
    Orders.OrderDate
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID; 

-- How many orders each customer placed

SELECT
    Customers.CompanyName,
    COUNT(Orders.OrderID) AS Total_Orders
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CompanyName
ORDER BY Total_Orders DESC;

-- Products that cost more than the average product price

SELECT
    ProductName,
    UnitPrice
FROM Products
WHERE UnitPrice > (
    SELECT AVG(UnitPrice)
    FROM Products
)
ORDER BY UnitPrice DESC; 