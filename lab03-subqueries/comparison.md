# Lab 03, L03-05: Subquery versus JOIN comparison

Student:
Date:
Repository revision (commit hash):

Write this document in English. Replace every placeholder in angle brackets and remove the guidance text in *italics*. Your explanations will be discussed during the defense.

## 1. Task

*Briefly restate the task: the business question (customers who ordered the product with the exact name `Tofu`), and the two implementations you compare.*

<Write one or two sentences here.>

## 2. Implementations

### 2.1 Subquery version

*Name the subquery type (uncorrelated, correlated) and its location in the query. Refer to the file and section: `solution.sql`, step 1a.*

```sql
<paste your final subquery version here>
```

### 2.2 JOIN-based version

*Explain how the JOIN version is built and what you did about duplicates (for example, DISTINCT, GROUP BY, or none).*

```sql
<paste your final JOIN version here>
```

## 3. Equivalence on Northwind

| Check | Query | Expected | Observed |
|---|---|---|---|
| Rows returned by subquery version | `SELECT COUNT(*) ...` | <number> | <number> |
| Rows returned by JOIN version | `SELECT COUNT(*) ...` | <number> | <number> |
| Rows in subquery version but not in JOIN version (`EXCEPT`) | <query reference> | 0 rows | <number of rows> |
| Rows in JOIN version but not in subquery version (`EXCEPT`) | <query reference> | 0 rows | <number of rows> |

*If any check returns rows, explain why in section 6 and correct the query before you submit.*

## 4. Control data

### 4.1 Description

*List the control rows you created and which case each one tests. Use a table.*

| Table | Rows | Case tested (for example: customer without orders, duplicate `Tofu` lines, `Longlife Tofu` only, `NULL` value) |
|---|---|---|
| <control.Customers> | <number> | <description> |
| <control.Orders> | <number> | <description> |
| <control.Products> | <number> | <description> |
| <control.Order Details> | <number> | <description> |

### 4.2 Results on control data

| Version | Returned customers | Matches the other version? |
|---|---|---|
| Subquery version | <list or count> | <yes / no> |
| JOIN version | <list or count> | <yes / no> |

*If the results differ, explain every difference row by row.*

## 5. Execution plans (optional)

*If you compared execution plans in SSMS (Include Actual Execution Plan), describe the main operators for each version in two or three sentences. Leave this section empty if you did not do this.*

<Write here.>

## 6. Explanation of differences

*Answer each question in English, in your own words. Each answer should be short and specific.*

1. Why does a plain `JOIN` without `DISTINCT` or `GROUP BY` produce duplicate customers? Which control row demonstrates this?
2. Which row in the control data has a `NULL` value, and how does it affect `NOT IN` compared with `IN` or a `JOIN`?
3. Why does `LIKE '%Tofu%'` give a different result from the exact comparison `= 'Tofu'`? Which product demonstrates this?
4. Which version would you choose for this task, and why?

<Write your answers here.>

## 7. Conclusion

<Write a short conclusion: are the two implementations equivalent, under which conditions, and what did the verification show?>

## 8. AI usage disclosure (if applicable)

```text
Tool name:
Purpose:
Affected part of the work (exercise IDs):
Verification method (how you checked the result in SSMS):
```
