# Lab 01. Single-Table SELECT Queries

| Item | Value |
|---|---|
| Duration | 2 academic hours |
| Maximum grade | 3 points |
| Database | Northwind (deployed from [database/northwind/](../database/northwind/)) |
| Tables used | `dbo.Employees`, `dbo.Orders` (single table per query) |
| Your file | [solution.sql](solution.sql) |

**Language policy.** English is the only permitted language for this laboratory work: SQL comments, identifiers you create, explanations, commit messages, and the AI usage disclosure. See the [root README](../README.md#language-policy).

## Learning goals

You will practise: `SELECT`, `WHERE`, logical operators (`AND`, `OR`, `NOT`), `LIKE`, calculated columns, column aliases, `DISTINCT`, `ORDER BY`, `TOP`, and `NULL` handling (`IS NULL`).

## Conventions

- **Reference date for ages.** Age is measured as **completed years** as of the fixed reference date **31 December 1997** (`1997-12-31`). Do not use `GETDATE()` or the current date. An employee whose birthday is on 31 December 1997 has completed that year.
- **Completed years.** `DATEDIFF(YEAR, BirthDate, ...)` counts calendar-year boundaries, not completed years, so it is not correct on its own. Make sure your formula accounts for whether the birthday has already occurred in the reference year.
- **Output.** Return exactly the columns listed for each exercise, in the order given. Use the aliases given in the exercise.
- **Sorting.** Apply the `ORDER BY` clause stated for each exercise. Where two rows can have equal sort keys, the tie-break rule given in the exercise applies.
- **Exact matching.** Compare text values exactly as written. Do not rely on the default collation's case-insensitivity in your final answer, but do use the values as they appear in the data.

## Exercises

### L01-01. Employees from London

Retrieve the employees whose city is `London`.

- Columns: `FirstName`, `LastName`, `City`
- Filter: `City = 'London'`
- Sorting: `LastName` ascending, then `FirstName` ascending

### L01-02. Employees by name pattern and an additional condition

Retrieve the employees whose first name begins with the letter `A` **and** whose country is `UK`.

- Columns: `FirstName`, `LastName`, `City`, `Country`
- Filter: a `LIKE` pattern on `FirstName` combined with a second condition on `Country` using a logical operator
- Sorting: `LastName` ascending, then `FirstName` ascending

### L01-03. Calculated age and sorting

Calculate the age of every employee as of 31 December 1997 (completed years).

- Columns: `FirstName`, `LastName`, `BirthDate`, `Age` (`Age` is a column alias for your calculated column)
- Sorting: `Age` **descending** (oldest first), then `LastName` ascending, then `FirstName` ascending. The last two keys are the tie-break rule; two employees share the same age in this data set.
- All 9 employees must appear.

### L01-04. Unique list of employee cities

Retrieve the distinct cities in which employees live.

- Columns: `City`
- Each city must appear exactly once.
- Sorting: `City` ascending
- If a `NULL` city exists, it must also appear once; explain in a comment how your query treats it.

### L01-05. Three oldest employees

Retrieve exactly the three oldest employees (oldest = earliest `BirthDate`).

- Columns: `FirstName`, `LastName`, `BirthDate`
- Sorting: `BirthDate` ascending (oldest first)
- Return exactly **three** rows. If two employees share the birth date at the third position, break the tie by `EmployeeID` ascending and return exactly three rows. Explain your choice in a comment.
- Use `TOP`. Do not use the age calculation from L01-03 to select the rows, because the required tie-break is on `BirthDate`.

### L01-06. Orders without a shipping date

Retrieve the orders that have no shipping date (`ShippedDate` is `NULL`).

- Table: `dbo.Orders`
- Columns: `OrderID`, `CustomerID`, `EmployeeID`, `OrderDate`, `ShippedDate`
- Filter: `ShippedDate IS NULL`. Comparison with `= NULL` does not work in SQL and must not be used.
- Sorting: `OrderID` ascending
- In a comment, state the number of rows returned and how you verified it (for example, by a second query using a different method).

## How to work

1. Deploy Northwind as described in [database/northwind/README.md](../database/northwind/README.md).
2. Open [solution.sql](solution.sql). Replace each `TODO` with your query. Keep the exercise ID comments.
3. Run each query in SSMS with the `Northwind` database selected. Check the column names, the row count, and the sorting.
4. Commit your work with a message such as `Complete Lab 01 - Single-table SQL queries`, and push.

## Submission artifacts

- [solution.sql](solution.sql) containing all six exercises, with your queries and short English comments.
- Reproducible results: the script must run from top to bottom in SSMS against a freshly deployed Northwind database without manual editing.
- Pushed commits in your repository, with meaningful English commit messages.
- The AI usage disclosure below, if you used AI tools.
- The link to the completed revision, submitted in Moodle.

## Assessment

| Criterion | 1 point | 0.5 points | 0 points |
|---|---|---|---|
| Correctness of implementation | All six queries return the required columns, filters, and sorting | Some queries are wrong, or results are partly correct and can be verified | Required results are absent or cannot be verified |
| Completeness and verification of results | All results are reproducible and verified as described | Partial verification, or some results are not verified | No verification, or results cannot be reproduced |
| Explanation of decisions during defense | You explain the age formula, the tie-break, the `NULL` handling, and the `TOP` choice | Partial explanation | No explanation |

## AI usage disclosure (if applicable)

Copy this block into your [solution.sql](solution.sql) header or into a short `AI-USAGE.md` section, in English:

```text
Tool name:
Purpose:
Affected part of the work (exercise IDs):
Verification method (how you checked the result in SSMS):
```
