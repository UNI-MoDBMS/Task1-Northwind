# Northwind sample database

This folder contains the classic Northwind sample database for Microsoft SQL Server, provided as a reproducible T-SQL script. All exercises in this repository are written for exactly this schema and data. Do not mix it with other Northwind distributions (see [Compatibility](#compatibility)).

## Contents

| File | Description |
|---|---|
| [instnwnd.sql](instnwnd.sql) | Upstream creation and population script. Copied byte-for-byte; not modified. |
| [LICENSE.txt](LICENSE.txt) | Upstream license (MIT) with the Microsoft copyright notice. |
| README.md | This document: provenance, deployment, and warnings. |

## Provenance

| Item | Value |
|---|---|
| Upstream repository | https://github.com/microsoft/sql-server-samples |
| Source file path | `samples/databases/northwind-pubs/instnwnd.sql` |
| Last commit that changed the file | `2f85f3724ee45776a5183ed34d064488a6e1dc53` (2023-04-18) |
| Upstream `master` commit at retrieval | `7f0630c531f83af7b78e371e55401c71b2c0de9c` |
| Retrieved on | 2027-01-02 |
| License | MIT, Copyright (c) Microsoft Corporation ([LICENSE.txt](LICENSE.txt); upstream: https://github.com/microsoft/sql-server-samples/blob/master/license.txt) |
| SHA-256 of `instnwnd.sql` | `3cc62b3fca6d244a47dbde698b809331e4f85988a0685b2b370717d431e94871` |
| SHA-256 of `LICENSE.txt` | `201f3705979e932c92cd3c6ddbddf4dc3c71dcc5a82089a1e4018227cfe1cf09` |

You can verify your copy with `certutil -hashfile instnwnd.sql SHA256` (Windows) or `sha256sum instnwnd.sql` (Linux/macOS).

The script header (`Copyright Microsoft, Inc. 1994 - 2000`) and the license text are preserved unchanged.

## What the script contains

Derived by static inspection of the script (not by running it; see [Validation status](#validation-status)):

- 13 tables: `Categories`, `CustomerCustomerDemo`, `CustomerDemographics`, `Customers`, `Employees`, `EmployeeTerritories`, `Order Details`, `Orders`, `Products`, `Region`, `Shippers`, `Suppliers`, `Territories`.
- 16 views and 11 stored procedures.
- Sample data: 9 employees, 91 customers, 77 products, 29 suppliers, 8 categories, 3 shippers, 830 orders, 2155 order lines.
- Dates are stored as `datetime` and the script sets `SET DATEFORMAT mdy`.
- Encoding: UTF-8 without a byte-order mark; line endings are LF.

The script **does not create a database** and contains **no `USE` statement**. It runs against whichever database is selected in SSMS when you execute it.

## Destructive operations (read before running)

> **WARNING.** The script begins with `DROP` statements for every table, view, and procedure it creates (13 tables, 16 views, 11 procedures). Each `DROP` runs only if an object with that name exists in the current database, but if you run the script again it removes all existing Northwind data and recreates it from the script.
>
> - Run it **only** in a dedicated, empty database named `Northwind`.
> - **Never** run it in `master`, `model`, `msdb`, a shared server, or any database that contains other data you need. Objects with the same names would be dropped.
> - Re-running the script resets the sample data. This is intentional, but it means any changes you make to Northwind data (for example, `INSERT` or `UPDATE` statements you try during an exercise) are lost.

## Compatibility

- The script is written in T-SQL using double-quoted identifiers such as `"Order Details"`. It requires `QUOTED_IDENTIFIER ON`; SSMS enables this by default, and the script also contains `set quoted_identifier on`.
- The script uses the deprecated types `ntext` and `image`. They still work on current SQL Server versions, but Microsoft recommends `nvarchar(max)` and `varbinary(max)`. Do not convert them during the course; the exercises do not depend on these columns.
- Use SQL Server Management Studio (SSMS) with a local, isolated SQL Server instance (for example, SQL Server Developer or Express edition). Do not use a shared university or production server.
- **Do not use other Northwind distributions.** Other Northwind copies (for example, sample databases in Access, SQLite, or a different Microsoft Northwind backup) can differ in table names, column names, and data. Exercises written for this script will fail or return different results on them.

## Deployment with SSMS

1. Open SSMS and connect to your isolated local SQL Server instance.
2. Create an empty database. In a new query window connected to the `master` database, run:

   ```sql
   CREATE DATABASE Northwind;
   GO
   ```

   If a database named `Northwind` already exists, do **not** drop it without checking it first. Inspect its contents, and if it is not a previous copy of this script, use a different name (for example, `Northwind_Lab`) and select that database in the steps below.

3. Open the script: **File > Open > File**, and select `instnwnd.sql`. If accented characters appear garbled (for example, `Blondesddsl père et fils`), use the dropdown next to the Open button, choose **Open with Encoding**, and select **UTF-8**.
4. In the toolbar, change the database selector from `master` to `Northwind`. Confirm that the selector shows `Northwind` **before** you execute the script.
5. Click **Execute** (or press F5). The script should finish without errors. Messages such as "Command(s) completed successfully" are expected.
6. Check the installation. In a new query window, with `Northwind` selected, run:

   ```sql
   SELECT
       (SELECT COUNT(*) FROM dbo.Employees)    AS employees,
       (SELECT COUNT(*) FROM dbo.Customers)    AS customers,
       (SELECT COUNT(*) FROM dbo.Orders)       AS orders,
       (SELECT COUNT(*) FROM dbo.[Order Details]) AS order_lines;
   ```

   The expected values are 9, 91, 830, and 2155. If they differ, re-run the script in the `Northwind` database and check again.

Once the check passes, the database is ready for Lab 01. Keep the database on your own instance; do not copy it into the repository as a backup file.

## Validation status

- The script was obtained from the upstream repository and verified by SHA-256 checksum. Its structure and sample-data counts were checked by static parsing of the `CREATE` and `INSERT` statements.
- **Runtime validation is pending.** No SQL Server instance was available when this repository was prepared, so the script has not yet been executed here. Instructors should run it once in an isolated instance and record the result in this README.
