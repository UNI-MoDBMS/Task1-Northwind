# Extra Challenges

These exercises are **optional**. They use the Northwind database deployed from [database/northwind/](../database/northwind/) and apply the conventions of the laboratory works. They are not part of the assessed laboratory grade unless your instructor says otherwise.

**Language policy.** English is the only permitted language for all work in this repository, including comments and identifiers. See the [root README](../README.md#language-policy).

## How to use this page

- Exercises are grouped by topic. Within each topic, the difficulty is marked: **★** basic, **★★** intermediate, **★★★** advanced.
- Write your solutions in a file you create, for example `extra-challenges/my-solutions.sql`, or in a section at the end of your lab `solution.sql`. Label each query with its ID (for example `EX-07`).
- Each exercise states the output columns and the sorting. Follow them exactly.

## Shared definitions

These definitions remove ambiguity from the exercises below.

| Term | Definition |
|---|---|
| Line amount | `Order Details.UnitPrice * Quantity * (1 - Discount)`. Use the `UnitPrice` stored in the order line, not `Products.UnitPrice`. |
| Order total | The sum of line amounts of one order. |
| Year 1997 | `OrderDate >= '1997-01-01'` and `OrderDate < '1998-01-01'`. |
| Domestic product | A product whose **supplier's** `Country` equals the **customer's** `Country`. All other products are non-domestic. |
| French product | A product whose supplier's `Country` is `France`. |
| Non-French product | A product whose supplier's `Country` is not `France`. |
| Late shipment | An order with `ShippedDate > RequiredDate`. An order with a `NULL` `ShippedDate` is **not** counted as late. |
| Money output | Round money values to two decimal places in the final output only. |

---

## A. Basic filtering and dates

### EX-01. Employees with a birthday in a given month ★

Retrieve the employees whose birthday falls in the month stored in a variable `@Month`. Set `@Month = 3`, then test again with `@Month = 12`. Do not use `GETDATE()`.

- Columns: `FirstName`, `LastName`, `BirthDate`
- Sorting: `DAY(BirthDate)`, then `LastName`

---

## B. Advanced aggregation

### EX-02. Sales by category in 1997 ★★

For each product category, calculate the total line amount of orders placed in 1997. Categories without 1997 sales must appear with `0.00`.

- Columns: `CategoryName`, `SalesIn1997`
- Sorting: `SalesIn1997` descending, then `CategoryName`

### EX-03. Total ordering sum per customer country ★★

For each customer country, calculate the total line amount of all orders (all years). Countries without orders do not appear.

- Columns: `Country`, `TotalSales`
- Sorting: `TotalSales` descending

### EX-04. Average order value per employee in 1997 ★★★

Calculate the order totals first, then the average order total per employee, for orders placed in 1997. Employees without 1997 orders must appear with `OrdersIn1997 = 0` and `AvgOrderValue = NULL`.

- Columns: `FirstName`, `LastName`, `OrdersIn1997`, `AvgOrderValue`
- Use a common table expression or a derived table for the order totals.
- Sorting: `LastName`, `FirstName`

---

## C. Conditional aggregation

### EX-05. Late shipments per employee in 1997 ★★

For each employee, count all orders placed in 1997 and the late shipments among them.

- Columns: `FirstName`, `LastName`, `OrdersIn1997`, `LateShipments`
- Use a `LEFT JOIN` so that every employee appears. Use a conditional aggregate (`SUM(CASE ...)` or `COUNT(CASE ...)`).
- Sorting: `LastName`, `FirstName`

### EX-06. Domestic and non-domestic sales per customer country ★★★

For each customer country, calculate the total line amount of domestic products and of non-domestic products, for all years.

- Columns: `Country`, `DomesticSales`, `NonDomesticSales`
- Countries without domestic sales show `0.00` in that column.
- Sorting: `Country`

---

## D. Complex joins

### EX-07. Tofu orders with quantities and totals ★★

For each customer who ordered the product with the exact name `Tofu`, calculate the total quantity and the total line amount of that product. Add a grand-total row at the end of the result (for example, with `ROLLUP` or `UNION ALL`), and label it clearly.

- Columns: `CompanyName`, `TotalQuantity`, `TotalAmount`
- Sorting: `CompanyName`, with the grand-total row last.

### EX-08. French customers who ordered non-French products (LEFT JOIN) ★★

List the French customers (`Customers.Country = 'France'`) who ordered at least one non-French product. Start from the customers and use `LEFT JOIN`s to the orders, order lines, products, and suppliers. Explain in a comment where you placed the filter on the supplier country, and why.

- Columns: `CompanyName` (each customer once)
- Sorting: `CompanyName`

### EX-09. French customers who ordered French products ★★

List the French customers who ordered at least one French product.

- Columns: `CompanyName` (each customer once)
- Sorting: `CompanyName`

---

## E. Advanced subqueries

### EX-10. French customers who ordered non-French products (subquery) ★★★

Solve the same task as EX-08 using a subquery (`EXISTS` or `IN`), without a `LEFT JOIN`. Compare the two results in a comment.

- Columns: `CompanyName`
- Sorting: `CompanyName`

### EX-11. Highest-priced product in each category ★★★

For each category, return every product whose `UnitPrice` equals the highest `UnitPrice` of that category. Use a correlated subquery. If two products tie, both are returned.

- Columns: `CategoryName`, `ProductName`, `UnitPrice`
- Sorting: `CategoryName`, `ProductName`

### EX-12. Customers who ordered in every year of the data set ★★★

A year belongs to the data set if at least one order was placed in it. Retrieve the customers who placed at least one order in **each** of the years 1996, 1997, and 1998. Use `NOT EXISTS` (or an equivalent) to express "every year".

- Columns: `CompanyName`
- Sorting: `CompanyName`

---

## F. Self-joins

### EX-13. Employees and their chiefs ★★

Show each employee with the name of their chief (the employee referenced by `ReportsTo`). Use a self-join with `LEFT JOIN`. The employee without a chief must appear with `NULL`.

- Columns: `EmployeeName` (`FirstName` and `LastName`, separated by a space), `ChiefName` (`NULL` if none)
- Sorting: `EmployeeName`

### EX-14. Employees with direct reports ★★

Retrieve each employee who is the chief of at least one other employee, with the number of direct reports.

- Columns: `FirstName`, `LastName`, `DirectReports`
- Sorting: `DirectReports` descending, then `LastName`

### EX-15. Employees who report to a chief in another city ★★

Using a self-join, find the employees whose chief works in a different city.

- Columns: `EmployeeName`, `EmployeeCity`, `ChiefCity`
- Sorting: `EmployeeName`
- Employees without a chief do not appear.

---

## G. Historical prices

### EX-16. Product price history ★★

For each product, show its current unit price and the distinct unit prices at which it was sold (taken from `Order Details`). A product that was never ordered must appear with `HistoricalPrice = NULL`. Eliminate duplicate pairs.

- Columns: `ProductName`, `UnitPrice` (from `Products`), `HistoricalPrice` (from `Order Details`)
- Sorting: `ProductName`, then `HistoricalPrice`

### EX-17. Order lines priced differently from the current price ★★

Count, for each product, the order lines whose stored `UnitPrice` differs from the current `Products.UnitPrice`. Only products with at least one such line appear.

- Columns: `ProductName`, `CurrentUnitPrice`, `DifferentPriceLines`
- Sorting: `DifferentPriceLines` descending, then `ProductName`

---

## H. Set operations

### EX-18. Cities of employees, customers, and order destinations ★★

Build the list of cities where employees live, where customers live, and where orders were shipped to (`Orders.ShipCity`). Each city must appear once. `NULL` values are excluded.

- Columns: `City`
- Use `UNION`.
- Sorting: `City`

### EX-19. Cities with both employees and customers ★★

List the cities where at least one employee and at least one customer live.

- Columns: `City`
- Use `INTERSECT`.
- Sorting: `City`

### EX-20. Customer cities that received no order ★★

List the customer cities to which no order was shipped (`Orders.ShipCity`). Exclude `NULL` values explicitly and explain in a comment how `EXCEPT` treats `NULL`.

- Columns: `City`
- Use `EXCEPT`.
- Sorting: `City`

### EX-21. Shipping cities without an employee ★★

List the shipping cities (`Orders.ShipCity`) in which no employee lives. Exclude `NULL` values.

- Columns: `City`
- Use `EXCEPT`.
- Sorting: `City`

---

## Migration notes for instructors

The exercises in this page replace the original list of 31 items in the former `README.md`. Every valuable item is kept, improved, or moved as follows.

| Original item | New location | Change |
|---|---|---|
| 1 | Removed | Trivial warm-up; replaced by the assessed Lab 01 exercises |
| 2 | Removed | Empty item |
| 3, 4 | L01-01, L01-02 | Formulation completed with columns and sorting |
| 5 | L01-03 | "Age over 55" depended on the current date; replaced with a fixed reference date |
| 6, 7 | L02-01 | Combined into one aggregate statistics exercise |
| 8, 9 | L02-02 | The original threshold of 60 returns no rows for this data set (no city has an average above 60); the threshold is now 40 |
| 10 | L03-01 | Uncorrelated subquery |
| 11 | L01-05 | Tie-break rule added |
| 12 | L01-04 | Distinct cities |
| 13 | EX-01 | "This month" depended on the current date; replaced with a month variable |
| 14 | L02-03 | Distinct employees |
| 15 | L02-04 | Date range placed in the `ON` clause |
| 16 | L03-02 | Correlated subquery |
| 17 | EX-05 | "Shipped after required date" defined as `ShippedDate > RequiredDate` |
| 18, 19 | L02-05 | Combined; counts and the "more than one order" rule |
| 20 | L03-03 | Subquery version |
| 21 | L03-04 | Exact product name; near-match trap documented |
| 22 | EX-07 | Grand-total row defined |
| 23, 24 | EX-08, EX-10 | Both versions kept; supplier-country rule defined |
| 25 | EX-09 | French products |
| 26 | EX-03 | Line-amount definition |
| 27 | EX-06 | "Domestic" defined |
| 28 | EX-02 | Year and zero-sales rule defined |
| 29 | EX-16 | Distinct historical prices and `NULL` rule defined; layout as columns |
| 30 | EX-13 | Self-join with `LEFT JOIN` |
| 31 | EX-18 | "Orders made to" defined as `ShipCity`; `UNION` |

New exercises that cover topics requested for this course: EX-04, EX-11, EX-12, EX-14, EX-15, EX-17, EX-19, EX-20, and EX-21.
