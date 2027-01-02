-- Lab 02, L02-06: Energy Consumption Monitoring report
-- Student:
-- Date:
--
-- Database: EnergyMonitoring (created by setup.sql). Do NOT use Northwind.
-- Language: English only (comments and identifiers).
-- Rules and column lists: see README.md in this folder.
--   - Units: kWh. Missing values (NULL) are excluded from sums, never treated as 0.
--   - Reading day: calendar date of measured_at.
--   - Meter MTR-004 has no readings and must not appear in any output.
--   - Peak day: largest SiteTotalKwh; on a tie, the earliest day.

USE EnergyMonitoring;
GO

-- ----------------------------------------------------------------------------
-- L02-06a. Daily consumption totals per meter.
-- Columns: MeterCode, ReadingDay, TotalKwh, ValidReadings, TotalReadings
-- Sorting: MeterCode, ReadingDay
-- TotalKwh is NULL when a meter-day has no valid reading.

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-06b. Site daily totals (all meters together).
-- Columns: ReadingDay, SiteTotalKwh, ValidReadings, TotalReadings
-- Sorting: ReadingDay

-- TODO: Write your SQL query here.
GO

-- ----------------------------------------------------------------------------
-- L02-06c. Peak consumption day, based on the site daily totals of L02-06b.
-- Columns: ReadingDay, SiteTotalKwh
-- Exactly one row; on a tie, return the earliest day.

-- TODO: Write your SQL query here.
GO
