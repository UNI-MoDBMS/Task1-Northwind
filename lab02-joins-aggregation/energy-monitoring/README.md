# Energy Consumption Monitoring: mini-case (Lab 02, L02-06)

This mini-case is a small, self-contained exercise. It uses its **own database**, `EnergyMonitoring`, and never modifies Northwind. You write SQL queries for daily consumption totals and the peak consumption day, and verify one indicator independently with Python and NumPy.

**Language policy.** English is the only permitted language in all files of this mini-case, including SQL comments, notebook text, and explanations. See the [root README](../../README.md#language-policy).

## Files

| File | Provided as | Purpose |
|---|---|---|
| [meters.csv](meters.csv) | Data, do not edit | Electricity meters (4 rows) |
| [readings.csv](readings.csv) | Data, do not edit | Consumption readings (84 rows) |
| [setup.sql](setup.sql) | Complete script | Creates the `EnergyMonitoring` database, the two tables, and loads the CSV data |
| [report.sql](report.sql) | Template with TODOs | Your SQL queries for L02-06a to L02-06c |
| [verification.ipynb](verification.ipynb) | Notebook scaffold with TODOs | Your NumPy verification for L02-06d |

## Dataset

### meters.csv

| Column | Type | Meaning |
|---|---|---|
| `meter_id` | integer | Primary key |
| `meter_code` | text | Meter identifier, for example `MTR-001` |
| `location` | text | Where the meter is installed |
| `installed_on` | date | Installation date |
| `unit` | text | Unit of measurement (`kWh`) |

The data contains four meters. **`MTR-004` (Workshop) has no readings.** Any query that starts from the readings must not return it as if it had consumption.

### readings.csv

| Column | Type | Meaning |
|---|---|---|
| `reading_id` | integer | Primary key |
| `meter_id` | integer | Foreign key to `Meters.meter_id` |
| `measured_at` | datetime | **Start** of a 6-hour interval, local time. Intervals start at 00:00, 06:00, 12:00, and 18:00. |
| `energy_kwh` | decimal or empty | Energy consumed during the interval, in **kilowatt-hours (kWh)**. An empty value is a **missing measurement**. |

The period covers **2025-01-06 to 2025-01-12** inclusive (7 calendar days). Each meter has 4 intervals per day, so a complete meter-day has 4 rows and a complete day for all three metered meters has 12 rows.

### Data characteristics (intentional)

- **Missing measurements.** Some `energy_kwh` values are empty (`NULL` in SQL). Some days are incomplete for one or more meters. One meter-day has no valid reading at all.
- **Repeated values.** Several readings have the identical value `1.250` kWh. These are **valid measurements** (different intervals, different `reading_id`), not duplicates. Do not remove them.
- **A meter without readings.** `MTR-004` must be handled explicitly.

## Definitions and rules

These rules define the correct answer. State them in your comments and in the notebook.

| Term | Definition |
|---|---|
| Unit | kWh. Display totals with three decimal places. |
| Reading day | The calendar date of `measured_at` (for example `CAST(measured_at AS DATE)`). All four intervals of a day belong to that day. |
| Valid reading | A row with `energy_kwh` that is **not** `NULL`. |
| Daily total | The **sum of valid readings** for the group (meter-day, or site-day). Missing values are **excluded**, never treated as `0`. |
| Valid reading count | The number of valid readings in the group. |
| Total reading count | The number of rows in the group, valid or missing. |
| Site daily total | The sum of valid readings of **all** meters for one reading day. |
| All-missing group | A group with zero valid readings has a daily total of `NULL`, **not** `0`. |
| Meter without readings | Produces no output rows in any L02-06 query. |
| Peak consumption day | The reading day with the **largest site daily total**. If two days tie, report the **earliest** day. |

The peak day is based on the totals as defined above. Days with more missing values usually have smaller totals. You must mention this effect in your defense, and you are not asked to correct it.

## Tasks

Write your queries in [report.sql](report.sql). Each task has an ID.

### L02-06a. Daily consumption totals per meter

For each meter and each reading day that has at least one reading row:

- Columns: `MeterCode`, `ReadingDay` (date), `TotalKwh` (sum of valid readings, `NULL` if none), `ValidReadings`, `TotalReadings`
- Sorting: `MeterCode`, then `ReadingDay`
- `MTR-004` must not appear.

### L02-06b. Site daily totals

For each reading day in the period, across all meters:

- Columns: `ReadingDay`, `SiteTotalKwh`, `ValidReadings`, `TotalReadings`
- Sorting: `ReadingDay`
- Use the rules above; the site total is the sum of valid readings of all meters.

### L02-06c. Peak consumption day

Find the peak consumption day based on `SiteTotalKwh` from L02-06b.

- Columns: `ReadingDay`, `SiteTotalKwh`
- Return exactly one row. If there is a tie, return the earliest day.
- Reuse the logic of L02-06b (for example, with a common table expression). Do not type the result manually.

### L02-06d. NumPy verification

Open [verification.ipynb](verification.ipynb) and compute **at least one** calculated indicator with Python and NumPy from `readings.csv`, for example the site daily total for every day (the same indicator as L02-06b). Compare your NumPy values with your SQL result and report any difference. The SQL and NumPy results must agree to three decimal places.

## Setup

1. Open [setup.sql](setup.sql) in SSMS. Connect to your isolated local SQL Server instance.
2. **Do not run it in the Northwind database.** The script creates and uses the separate `EnergyMonitoring` database itself. Run it from any database context, for example `master`.
3. Execute the script (F5). It creates `EnergyMonitoring`, the tables `dbo.Meters` and `dbo.Readings`, and loads the data. The last query shows the number of meters, readings, and missing values.

> **WARNING.** Re-running `setup.sql` drops and recreates `dbo.Readings` and `dbo.Meters` **inside `EnergyMonitoring` only**. Any changes you made to that data are lost. Do not run the script against a database that has other data you need. Northwind is never touched.

4. Open [report.sql](report.sql), select the `EnergyMonitoring` database, and write your queries.

For the notebook, use Python 3.10 or newer with NumPy and Jupyter Notebook (or JupyterLab). Run the notebook from this folder so that the relative path `readings.csv` resolves.

## Submission artifacts

- [report.sql](report.sql) with queries for L02-06a to L02-06c, each preceded by its ID.
- [verification.ipynb](verification.ipynb) with your code, its outputs, and a short English conclusion (at least one indicator verified).
- Short English comments explaining the rules you applied to `NULL` values, repeated values, and the meter without readings.
- Pushed commits with meaningful English messages.

## Assessment (part of Lab 02)

Points are awarded under the Lab 02 criteria in the [Lab 02 README](../README.md#assessment). For this mini-case, the evidence is:

- **Correctness:** the SQL queries follow the rules above, including missing-value handling and the tie-break.
- **Verification:** the NumPy indicator matches the SQL result.
- **Defense:** you can explain why a `NULL` is not a zero, why `MTR-004` is absent, and how missing values affect the peak day.
