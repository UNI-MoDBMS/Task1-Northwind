# Lab 03. SQL Subqueries

| Item | Value |
|---|---|
| Duration | 2 academic hours |
| Maximum grade | 3 points |
| Database | Northwind (deployed from [database/northwind/](../database/northwind/)) |
| Your files | [solution.sql](solution.sql), [comparison.md](comparison.md) |

**Language policy.** English is the only permitted language for this laboratory work, including SQL comments, the comparison document, explanations, commit messages, and the AI usage disclosure. See the [root README](../README.md#language-policy).

## Learning goals

You will practise: uncorrelated subqueries (in `WHERE`, with `=` and `IN`), correlated subqueries (in the `SELECT` list and in `WHERE`), subqueries with `GROUP BY` and `HAVING`, and the verification of equivalent implementations (subquery versus `JOIN`) using control data.

## Conventions

- Age, 1997, shipping city, and exact matching follow the conventions of [Lab 01](../lab01-select/README.md#conventions) and [Lab 02](../lab02-joins-aggregation/README.md#conventions).
- **Exact product name.** The product `Tofu` has `ProductID = 14`. Another product, `Longlife Tofu`, contains the word `Tofu` as well. Use the exact name `'Tofu'`; do not use `LIKE '%Tofu%'`.
- **Duplicates.** Unless an exercise says otherwise, a customer must appear once in the result even if they placed several matching orders.
- **Where a subquery is required.** The exercise states which kind of subquery to use (uncorrelated or correlated). Write exactly that kind; a `JOIN` is not an acceptable substitute in L03-01 to L03-04.

## Exercises

### L03-01. Oldest employee(s) with an uncorrelated subquery

Retrieve the oldest employee or employees (earliest `BirthDate`). Use an **uncorrelated** subquery that computes the minimum birth date.

- Columns: `FirstName`, `LastName`, `BirthDate`
- If several employees share the earliest birth date, return all of them.
- Sorting: `LastName`, `FirstName`

### L03-02. Orders per employee with a correlated subquery

Calculate the number of orders each employee has processed (all years). Use a **correlated** subquery in the `SELECT` list that refers to the current employee.

- Columns: `FirstName`, `LastName`, `OrderCount`
- Every employee must appear; an employee with no orders shows `0`.
- Sorting: `LastName`, `FirstName`

### L03-03. French customers with more than one order, using a subquery

Retrieve the names of French customers (`Country = 'France'`) who placed more than one order (all years). Use a **subquery** that returns the qualifying customers (for example, with `GROUP BY` and `HAVING` inside the subquery). Do not write the outer query with `GROUP BY`.

- Columns: `CompanyName`
- Expected result set: the same set of companies as L02-05 (without the count column).
- Sorting: `CompanyName`

### L03-04. Customers who ordered the product Tofu, using a subquery

Retrieve the names of customers who ordered the product with the exact name `Tofu`. Use a **subquery** (an uncorrelated subquery that finds the relevant `ProductID` or the matching order IDs is acceptable). Each customer appears once.

- Columns: `CompanyName`
- Sorting: `CompanyName`
- Do not return customers who ordered only `Longlife Tofu`.

### L03-05. Subquery versus an equivalent JOIN-based solution

Choose **L03-04** as the basis for this exercise.

1. Write the **subquery** solution (from L03-04) and an **equivalent JOIN-based** solution in [solution.sql](solution.sql). Both must return the same customers.
2. **Verify equivalence on Northwind.** Show that the two result sets are identical, for example with `EXCEPT` in both directions. Both differences must be empty. Record the row counts in [comparison.md](comparison.md).
3. **Verify equivalence on control data.** Create a small control data set in a separate schema named `control` (see below). Run both versions on the control data, using the same query text with `dbo.` replaced by `control.`. The results must be equivalent, or you must explain every difference.
4. **Explain the differences.** Document in [comparison.md](comparison.md): duplicates produced by an un-aggregated `JOIN`, the effect of `NULL` values on `NOT IN` versus `IN`, and any difference in execution plan you observed (optional, with a short explanation).

#### Required control data

Create the schema and tables in [solution.sql](solution.sql) (section L03-05) with the same column names as Northwind. The data must contain, at least:

- a customer with **no orders** (must not appear in either version);
- a customer with **exactly one** order that contains `Tofu`;
- a customer with **several** orders that contain `Tofu`, including more than one `Tofu` line in the same order (the duplicate trap for `JOIN`);
- a customer whose orders contain **only** `Longlife Tofu` (the near-match trap);
- at least one row with a `NULL` value in a column used by the `NOT IN` version, so that the `NULL` behaviour can be observed.

Control data must be created by your own script and must be deleted or kept only in the `control` schema. Never modify the `dbo` tables.

## How to work

1. Deploy Northwind as described in [database/northwind/README.md](../database/northwind/README.md).
2. Complete L03-01 to L03-04 in [solution.sql](solution.sql).
3. Complete L03-05 in [solution.sql](solution.sql), including the control data.
4. Fill in [comparison.md](comparison.md) with the results, the control-data description, and your explanations.
5. Commit with a message such as `Complete Lab 03 - Subqueries` (you may split it into several commits), and push.

## Submission artifacts

- [solution.sql](solution.sql) with L03-01 to L03-05, including the control data script.
- [comparison.md](comparison.md) completed in English.
- Reproducible results: the script runs from top to bottom against a freshly deployed Northwind database.
- Pushed commits with meaningful English messages.
- The AI usage disclosure below, if you used AI tools.
- The link to the completed revision, submitted in Moodle.

## Assessment

| Criterion | 1 point | 0.5 points | 0 points |
|---|---|---|---|
| Correctness of implementation | All five exercises return the required results, and the subquery types are as requested | Some results are wrong, or the required subquery type is not used in some exercises | Required results are absent or cannot be verified |
| Completeness and verification of results | Equivalence is shown on Northwind (empty differences) and on control data; counts are recorded in `comparison.md` | Verification is partial (for example, only on Northwind, or only on control data) | No verification, or results cannot be reproduced |
| Explanation of decisions during defense | You explain correlated versus uncorrelated subqueries, the `NULL` behaviour of `NOT IN`, and why a plain `JOIN` can produce duplicates | Partial explanation | No explanation |

## AI usage disclosure (if applicable)

Copy this block into the header of [solution.sql](solution.sql) or into [comparison.md](comparison.md), in English:

```text
Tool name:
Purpose:
Affected part of the work (exercise IDs):
Verification method (how you checked the result in SSMS):
```
