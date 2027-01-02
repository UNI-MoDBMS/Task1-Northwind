-- Lab 01: Single-Table SELECT Queries
-- Student:
-- Date:
--
-- Database: Northwind (run with the Northwind database selected in SSMS).
-- Language: English only (comments and identifiers).
-- Instructions: see README.md in this folder.

USE Northwind;
GO

-- ----------------------------------------------------------------------------
-- Example (not assessed): list all product categories in alphabetical order.
-- Expected columns: CategoryID, CategoryName
-- ----------------------------------------------------------------------------
SELECT CategoryID, CategoryName
FROM dbo.Categories
ORDER BY CategoryName;
GO

-- ----------------------------------------------------------------------------
-- L01-01
-- Retrieve employees from London.
-- Columns: FirstName, LastName, City
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L01-02
-- Retrieve employees whose first name begins with the letter A and whose country is UK.
-- Columns: FirstName, LastName, City, Country
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L01-03
-- Calculate the age of each employee as of 1997-12-31 (completed years).
-- Columns: FirstName, LastName, BirthDate, Age (alias)
-- Sorting: Age DESC, LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L01-04
-- Retrieve the unique list of employee cities.
-- Columns: City
-- Sorting: City
-- Comment: state how a NULL city is treated, if one exists.

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L01-05
-- Retrieve exactly the three oldest employees.
-- Columns: FirstName, LastName, BirthDate
-- Sorting: BirthDate ASC; explain your tie-break in a comment.

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L01-06
-- Retrieve orders without a shipping date.
-- Columns: OrderID, CustomerID, EmployeeID, OrderDate, ShippedDate
-- Sorting: OrderID
-- Comment: state the row count and how you verified it.

-- TODO: Write your SQL query here.
GO
