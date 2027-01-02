-- Lab 03: SQL Subqueries
-- Student:
-- Date:
--
-- Database: Northwind (run with the Northwind database selected in SSMS).
-- Language: English only (comments and identifiers).
-- Instructions: see README.md in this folder.

USE Northwind;
GO

-- ----------------------------------------------------------------------------
-- Example (not assessed): suppliers that supply at least one product of the
-- category 'Beverages', using an uncorrelated subquery.
-- Expected columns: CompanyName
-- ----------------------------------------------------------------------------
SELECT s.CompanyName
FROM dbo.Suppliers AS s
WHERE s.SupplierID IN (
    SELECT p.SupplierID
    FROM dbo.Products AS p
    INNER JOIN dbo.Categories AS c
        ON c.CategoryID = p.CategoryID
    WHERE c.CategoryName = N'Beverages'
)
ORDER BY s.CompanyName;
GO

-- ----------------------------------------------------------------------------
-- L03-01
-- Oldest employee(s): uncorrelated subquery with MIN(BirthDate). Keep all ties.
-- Columns: FirstName, LastName, BirthDate
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L03-02
-- Number of orders per employee: correlated subquery in the SELECT list.
-- Columns: FirstName, LastName, OrderCount (0 for employees without orders)
-- Sorting: LastName, FirstName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L03-03
-- French customers with more than one order, using a subquery.
-- Columns: CompanyName
-- Sorting: CompanyName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L03-04
-- Customers who ordered the product with the exact name 'Tofu', using a subquery.
-- Columns: CompanyName (each customer once)
-- Sorting: CompanyName

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L03-05
-- Equivalence check: subquery version versus JOIN-based version of L03-04.
-- Step 1: the subquery version (from L03-04) and the JOIN version, on Northwind.
-- Step 2: EXCEPT checks in both directions (each must return no rows).
-- Step 3: control data in the schema 'control' and both versions rerun against it.
-- Record all results and explanations in comparison.md.
-- ----------------------------------------------------------------------------

-- Step 1a. Subquery version on Northwind.
-- TODO: Write your SQL query here.
GO

-- Step 1b. JOIN-based version on Northwind.
-- TODO: Write your SQL query here.
GO

-- Step 2. Equivalence checks on Northwind (both must return zero rows).
-- TODO: Write your EXCEPT queries here.
GO

-- Step 3. Control data.
-- TODO: Create the schema 'control' and the control tables (Customers, Orders,
--       Products, Order Details) with at least the cases listed in README.md.
--       Use the same column names as Northwind. Do not modify dbo tables.
GO

-- Step 3 (continued). Run the subquery version and the JOIN version with
--       dbo. replaced by control. and compare the results.
-- TODO: Write your SQL queries here.
GO
