# Lab 02. Multi-Table Queries and Aggregation

| Item | Value |
|---|---|
| Duration | 4 academic hours |
| Maximum grade | 3 points |
| Databases | Northwind (L02-01 to L02-05); EnergyMonitoring (L02-06) |
| Your files | [solution.sql](solution.sql) (L02-01 to L02-05); [energy-monitoring/report.sql](energy-monitoring/report.sql) (L02-06) |
| Mini-case | [energy-monitoring/](energy-monitoring/) (see its [README](energy-monitoring/README.md)) |

**Language policy.** English is the only permitted language for this laboratory work, including SQL comments, notebook content, explanations, commit messages, and the AI usage disclosure. See the [root README](../README.md#language-policy).

## Learning goals

You will practise: `JOIN`, `LEFT JOIN`, the aggregate functions `COUNT`, `MIN`, `MAX`, and `AVG`, `GROUP BY`, `HAVING`, and report generation from related tables.

## Conventions

These rules apply to all exercises in this laboratory work.

- **Age** is defined as in [Lab 01](../lab01-select/README.md#conventions): completed years as of `1997-12-31`.
- **Average age** is displayed with two decimal places. In T-SQL, `AVG` over an `INT` column returns an `INT` and truncates the result. Convert the values to `DECIMAL` before averaging, and state how you rounded the result.
- **Year 1997** means `OrderDate >= '1997-01-01'` **and** `OrderDate < '1998-01-01'`. Do not use `BETWEEN` with `'1997-12-31'`, because it can miss orders with a time component on that day.
- **Shipping city** means `Orders.ShipCity`, the destination of the order. It is not the customer's city.
- **Records without matches.** When an exercise says "including", use a `LEFT JOIN` (or an equivalent) and make sure that unmatched rows appear with a count of `0`. A condition on the right-hand table placed in the `WHERE` clause turns the `LEFT JOIN` into an inner join; place date filters for a `LEFT JOIN` in the `ON` clause instead.
- **Counting.** Use `COUNT(o.OrderID)` when counting orders through a `LEFT JOIN`. `COUNT(*)` counts the unmatched row as 1.

## Exercises

### L02-01. Aggregate employee statistics

Calculate statistics for **all** employees in one row.

- Columns: `EmployeeCount`, `MinAge`, `MaxAge`, `AvgAge` (two decimal places)
- Use the age definition from the conventions.
- Sorting: not applicable (one row).

### L02-02. Employee statistics by city, filtered with HAVING

Group the employees by `City`. For each city, calculate the number of employees and the minimum, maximum, and average age.

- Columns: `City`, `EmployeeCount`, `MinAge`, `MaxAge`, `AvgAge` (two decimal places)
- Keep only the cities whose **average age is greater than 40**. Use `HAVING` for this filter, not `WHERE`.
- Sorting: `City` ascending.
- Note: the threshold of 40 is a value chosen for this data set. In your comment, list which cities are excluded and why.

### L02-03. Employees who processed orders shipped to Madrid

Retrieve the employees who processed at least one order whose `ShipCity` is `Madrid`.

- Columns: `FirstName`, `LastName`
- Each employee must appear **once**, regardless of how many Madrid orders they processed.
- Sorting: `LastName` ascending, then `FirstName` ascending.

### L02-04. Orders processed per employee in 1997, including employees without orders

For **every** employee, count the orders they processed in 1997.

- Columns: `FirstName`, `LastName`, `OrdersIn1997`
- Use a `LEFT JOIN` from `dbo.Employees` to `dbo.Orders`. An employee without 1997 orders must appear with `OrdersIn1997 = 0`.
- Put the 1997 date range in the `ON` clause (see the conventions).
- Sorting: `LastName` ascending, then `FirstName` ascending.

### L02-05. French customers with more than one order

For customers whose `Country` is `France`, count all their orders (all years) and keep only those with **more than one** order.

- Columns: `CompanyName`, `OrderCount`
- Use `GROUP BY` and `HAVING`.
- Customers without orders are not included, because their count is not greater than 1.
- Sorting: `CompanyName` ascending.

### L02-06. Energy Consumption Monitoring mini-case

This is a self-contained exercise with its own dataset and database. It is described in [energy-monitoring/README.md](energy-monitoring/README.md). You will:

- write SQL queries for daily consumption totals and the peak consumption day, in [energy-monitoring/report.sql](energy-monitoring/report.sql);
- verify one indicator independently with Python and NumPy in [energy-monitoring/verification.ipynb](energy-monitoring/verification.ipynb).

## How to work

1. Deploy Northwind as described in [database/northwind/README.md](../database/northwind/README.md).
2. Work through L02-01 to L02-05 in [solution.sql](solution.sql). Replace each `TODO`.
3. Deploy the energy mini-case with [energy-monitoring/setup.sql](energy-monitoring/setup.sql), then complete [energy-monitoring/report.sql](energy-monitoring/report.sql) and the notebook.
4. Commit each part with an English message, for example `Complete Lab 02 - Joins and aggregation`, and push.

## Submission artifacts

- [solution.sql](solution.sql) with L02-01 to L02-05.
- [energy-monitoring/report.sql](energy-monitoring/report.sql) with your queries for L02-06.
- [energy-monitoring/verification.ipynb](energy-monitoring/verification.ipynb) with your NumPy code, outputs, and conclusions.
- Short English comments in each file explaining non-obvious decisions (for example, the threshold in L02-02 or the date handling in L02-04).
- Pushed commits with meaningful English messages.
- The AI usage disclosure below, if you used AI tools.
- The link to the completed revision, submitted in Moodle.

## Assessment

| Criterion | 1 point | 0.5 points | 0 points |
|---|---|---|---|
| Correctness of implementation | All queries, including the energy mini-case, return the required columns, groups, and filters | Some queries are wrong or partly correct, and the errors can be verified | Required results are absent or cannot be verified |
| Completeness and verification of results | Results are reproducible; the energy indicator is verified in NumPy and matches the SQL result | Partial verification, or the NumPy check is incomplete | No verification, or results cannot be reproduced |
| Explanation of decisions during defense | You explain the `LEFT JOIN` and `ON`/`WHERE` placement, the `HAVING` filters, the missing-value rules, and the peak-day rule | Partial explanation | No explanation |

## AI usage disclosure (if applicable)

Copy this block into the header of your files or into a short `AI-USAGE.md`, in English:

```text
Tool name:
Purpose:
Affected part of the work (exercise IDs):
Verification method (how you checked the result in SSMS or Python):
```
