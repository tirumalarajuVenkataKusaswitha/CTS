CREATE DATABASE EcommerceDB;
USE EcommerceDB;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- ==========================================
-- Insert Sample Data
-- ==========================================

INSERT INTO Products VALUES
(101, 'Laptop Pro', 'Electronics', 80000),
(102, 'Laptop Air', 'Electronics', 80000),
(103, 'Tablet', 'Electronics', 45000),
(104, 'Mouse', 'Electronics', 1200),
(105, 'Keyboard', 'Electronics', 1500),

(201, 'Office Chair', 'Furniture', 15000),
(202, 'Study Table', 'Furniture', 15000),
(203, 'Sofa', 'Furniture', 30000),
(204, 'Bookshelf', 'Furniture', 12000),
(205, 'Bed', 'Furniture', 25000),

(301, 'T-Shirt', 'Clothing', 1200),
(302, 'Jeans', 'Clothing', 2500),
(303, 'Jacket', 'Clothing', 5000),
(304, 'Sweater', 'Clothing', 5000),
(305, 'Cap', 'Clothing', 700);

-- ==========================================
-- Display Table
-- ==========================================

SELECT * FROM Products;

-- ==========================================
-- ROW_NUMBER()
-- Assigns a unique number within each category
-- ==========================================

SELECT
    ProductID,
    ProductName,
    Category,
    Price,
    ROW_NUMBER() OVER (
        PARTITION BY Category
        ORDER BY Price DESC
    ) AS RowNo
FROM Products;

-- ==========================================
-- RANK()
-- Same rank for ties, skips next rank
-- ==========================================

SELECT
    ProductID,
    ProductName,
    Category,
    Price,
    RANK() OVER(
        PARTITION BY Category
        ORDER BY Price DESC
    ) AS Product_Rank
FROM Products;

-- ==========================================
-- DENSE_RANK()
-- Same rank for ties, no skipped ranks
-- ==========================================

SELECT
    ProductID,
    ProductName,
    Category,
    Price,
    DENSE_RANK() OVER(
        PARTITION BY Category
        ORDER BY Price DESC
    ) AS Dense_Rank
FROM Products;

-- ==========================================
-- Top 3 Most Expensive Products in Each Category
-- ==========================================

SELECT *
FROM
(
    SELECT
        ProductID,
        ProductName,
        Category,
        Price,
        DENSE_RANK() OVER(
            PARTITION BY Category
            ORDER BY Price DESC
        ) AS Rank_No
    FROM Products
) RankedProducts
WHERE Rank_No <= 3;

-- ==========================================
-- Alternative using ROW_NUMBER()
-- Returns exactly 3 products per category
-- ==========================================

SELECT *
FROM
(
    SELECT
        ProductID,
        ProductName,
        Category,
        Price,
        ROW_NUMBER() OVER(
            PARTITION BY Category
            ORDER BY Price DESC
        ) AS Row_No
    FROM Products
) RankedProducts
WHERE Row_No <= 3;

-- ==========================================
-- Alternative using RANK()
-- May return more than 3 rows if ties exist
-- ==========================================

SELECT *
FROM
(
    SELECT
        ProductID,
        ProductName,
        Category,
        Price,
        RANK() OVER(
            PARTITION BY Category
            ORDER BY Price DESC
        ) AS Product_Rank
    FROM Products
) RankedProducts
WHERE Product_Rank <= 3;

