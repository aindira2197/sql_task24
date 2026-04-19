CREATE TABLE Sales(
    Product VARCHAR(255),
    Jan_Sales DECIMAL(10,2),
    Feb_Sales DECIMAL(10,2),
    Mar_Sales DECIMAL(10,2),
    Apr_Sales DECIMAL(10,2)
);

INSERT INTO Sales (Product, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
VALUES ('Product A', 1000.00, 1200.00, 1100.00, 1300.00),
       ('Product B', 2000.00, 2200.00, 2100.00, 2300.00),
       ('Product C', 3000.00, 3200.00, 3100.00, 3300.00);

SELECT Product, Month, Sales
FROM 
(
    SELECT Product, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales
    FROM Sales
) AS SourceTable
UNPIVOT 
(
    Sales
    FOR Month IN (Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
) AS UnpivotTable;

CREATE TABLE Customer(
    CustomerID INT,
    CustomerName VARCHAR(255),
    Jan_Sales DECIMAL(10,2),
    Feb_Sales DECIMAL(10,2),
    Mar_Sales DECIMAL(10,2),
    Apr_Sales DECIMAL(10,2)
);

INSERT INTO Customer (CustomerID, CustomerName, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
VALUES (1, 'Customer A', 1000.00, 1200.00, 1100.00, 1300.00),
       (2, 'Customer B', 2000.00, 2200.00, 2100.00, 2300.00),
       (3, 'Customer C', 3000.00, 3200.00, 3100.00, 3300.00);

SELECT CustomerID, CustomerName, Month, Sales
FROM 
(
    SELECT CustomerID, CustomerName, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales
    FROM Customer
) AS SourceTable
UNPIVOT 
(
    Sales
    FOR Month IN (Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
) AS UnpivotTable;

CREATE TABLE Orders(
    OrderID INT,
    OrderDate DATE,
    Jan_Sales DECIMAL(10,2),
    Feb_Sales DECIMAL(10,2),
    Mar_Sales DECIMAL(10,2),
    Apr_Sales DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, OrderDate, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
VALUES (1, '2022-01-01', 1000.00, 1200.00, 1100.00, 1300.00),
       (2, '2022-02-01', 2000.00, 2200.00, 2100.00, 2300.00),
       (3, '2022-03-01', 3000.00, 3200.00, 3100.00, 3300.00);

SELECT OrderID, OrderDate, Month, Sales
FROM 
(
    SELECT OrderID, OrderDate, Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales
    FROM Orders
) AS SourceTable
UNPIVOT 
(
    Sales
    FOR Month IN (Jan_Sales, Feb_Sales, Mar_Sales, Apr_Sales)
) AS UnpivotTable;