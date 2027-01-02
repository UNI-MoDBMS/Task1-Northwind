-- Lab 02: Multi-Table Queries and Aggregation
-- Student:
-- Date:
--
-- Database: Northwind (run with the Northwind database selected in SSMS).
-- Language: English only (comments and identifiers).
-- Instructions: see README.md in this folder.
-- Exercise L02-06 (energy mini-case) is written in energy-monitoring/report.sql.

USE Northwind;
GO

-- ----------------------------------------------------------------------------
-- Example (not assessed): number of products per category, with the category name.
-- Expected columns: CategoryName, ProductCount
-- ----------------------------------------------------------------------------
SELECT c.CategoryName, COUNT(p.ProductID) AS ProductCount
FROM dbo.Categories AS c
LEFT JOIN dbo.Products AS p
    ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY c.CategoryName;
GO

-- ----------------------------------------------------------------------------
-- L02-01
-- Aggregate employee statistics for all employees (one row).
-- Columns: EmployeeCount, MinAge, MaxAge, AvgAge (two decimal places)
-- Age: completed years as of 1997-12-31. Convert to DECIMAL before AVG.

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-02
-- Employee statistics grouped by City; keep cities with average age > 40 (HAVING).
-- Columns: City, EmployeeCount, MinAge, MaxAge, AvgAge (two decimal places)
-- Sorting: City
-- Comment: list the excluded cities and why.

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-03
-- Employees who processed at least one order shipped to Madrid (ShipCity = 'Madrid').
-- Columns: FirstName, LastName (each employee once)
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-04
-- Orders processed in 1997 per employee, including employees with no orders (LEFT JOIN).
-- Columns: FirstName, LastName, OrdersIn1997
-- The 1997 date range belongs in the ON clause.
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-05
-- French customers with more than one order (all years). Use GROUP BY and HAVING.
-- Columns: CompanyName, OrderCount
-- Sorting: CompanyName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-06
-- Energy Consumption Monitoring: see energy-monitoring/README.md and report.sql.
-- ----------------------------------------------------------------------------
