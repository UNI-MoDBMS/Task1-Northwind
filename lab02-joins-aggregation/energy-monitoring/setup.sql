-- ============================================================================
-- Energy Consumption Monitoring - database setup
-- Lab 02, mini-case. Target: Microsoft SQL Server (T-SQL), SSMS.
--
-- This script creates a SEPARATE database named EnergyMonitoring.
-- It does NOT touch the Northwind database.
--
-- WARNING: Re-running this script drops and recreates the tables
-- dbo.Readings and dbo.Meters INSIDE the EnergyMonitoring database only.
-- Any data you added to those tables will be lost.
--
-- Data source: meters.csv and readings.csv in this folder (the INSERT
-- statements below were generated from those files and must stay identical).
-- Units: energy_kwh is kilowatt-hours (kWh) consumed during one 6-hour
-- interval that starts at measured_at. NULL means a missing measurement.
-- ============================================================================

IF DB_ID(N'EnergyMonitoring') IS NULL
    CREATE DATABASE EnergyMonitoring;
GO

USE EnergyMonitoring;
GO

-- Drop only the two mini-case tables (child table first because of the foreign key).
IF OBJECT_ID(N'dbo.Readings', N'U') IS NOT NULL DROP TABLE dbo.Readings;
IF OBJECT_ID(N'dbo.Meters', N'U') IS NOT NULL DROP TABLE dbo.Meters;
GO

CREATE TABLE dbo.Meters
(
    meter_id     INT            NOT NULL CONSTRAINT PK_Meters PRIMARY KEY,
    meter_code   NVARCHAR(20)   NOT NULL CONSTRAINT UQ_Meters_Code UNIQUE,
    location     NVARCHAR(100)  NOT NULL,
    installed_on DATE           NOT NULL,
    unit         NVARCHAR(10)   NOT NULL
);
GO

CREATE TABLE dbo.Readings
(
    reading_id  INT            NOT NULL CONSTRAINT PK_Readings PRIMARY KEY,
    meter_id    INT            NOT NULL CONSTRAINT FK_Readings_Meters REFERENCES dbo.Meters (meter_id),
    measured_at DATETIME2(0)   NOT NULL,
    energy_kwh  DECIMAL(9, 3)  NULL,     -- NULL = missing measurement
    CONSTRAINT UQ_Readings_Meter_Time UNIQUE (meter_id, measured_at)
);
GO

INSERT INTO dbo.Meters (meter_id, meter_code, location, installed_on, unit)
VALUES
    (1, N'MTR-001', N'Block A - Ground floor', CAST(N'2024-06-01' AS DATE), N'kWh'),
    (2, N'MTR-002', N'Block A - First floor', CAST(N'2024-06-01' AS DATE), N'kWh'),
    (3, N'MTR-003', N'Block B - Main panel', CAST(N'2024-06-15' AS DATE), N'kWh'),
    (4, N'MTR-004', N'Workshop', CAST(N'2024-07-01' AS DATE), N'kWh');
GO

INSERT INTO dbo.Readings (reading_id, meter_id, measured_at, energy_kwh)
VALUES
    (1, 1, '2025-01-06T00:00:00', 0.897),
    (2, 1, '2025-01-06T06:00:00', 0.930),
    (3, 1, '2025-01-06T12:00:00', 1.695),
    (4, 1, '2025-01-06T18:00:00', 1.572),
    (5, 1, '2025-01-07T00:00:00', 1.250),
    (6, 1, '2025-01-07T06:00:00', 1.250),
    (7, 1, '2025-01-07T12:00:00', 1.692),
    (8, 1, '2025-01-07T18:00:00', 1.677),
    (9, 1, '2025-01-08T00:00:00', 1.034),
    (10, 1, '2025-01-08T06:00:00', 1.101),
    (11, 1, '2025-01-08T12:00:00', 1.870),
    (12, 1, '2025-01-08T18:00:00', 1.983),
    (13, 1, '2025-01-09T00:00:00', 1.136),
    (14, 1, '2025-01-09T06:00:00', 1.085),
    (15, 1, '2025-01-09T12:00:00', 1.859),
    (16, 1, '2025-01-09T18:00:00', 1.918),
    (17, 1, '2025-01-10T00:00:00', NULL),
    (18, 1, '2025-01-10T06:00:00', 0.975),
    (19, 1, '2025-01-10T12:00:00', 1.675),
    (20, 1, '2025-01-10T18:00:00', 1.939),
    (21, 1, '2025-01-11T00:00:00', 0.890),
    (22, 1, '2025-01-11T06:00:00', 0.998),
    (23, 1, '2025-01-11T12:00:00', 1.546),
    (24, 1, '2025-01-11T18:00:00', 1.704),
    (25, 1, '2025-01-12T00:00:00', 1.154),
    (26, 1, '2025-01-12T06:00:00', 1.001),
    (27, 1, '2025-01-12T12:00:00', 1.547),
    (28, 1, '2025-01-12T18:00:00', 1.913),
    (29, 2, '2025-01-06T00:00:00', 0.669),
    (30, 2, '2025-01-06T06:00:00', 0.876),
    (31, 2, '2025-01-06T12:00:00', 1.174),
    (32, 2, '2025-01-06T18:00:00', 1.225),
    (33, 2, '2025-01-07T00:00:00', 0.642),
    (34, 2, '2025-01-07T06:00:00', 0.733),
    (35, 2, '2025-01-07T12:00:00', 1.216),
    (36, 2, '2025-01-07T18:00:00', 1.041),
    (37, 2, '2025-01-08T00:00:00', 0.844),
    (38, 2, '2025-01-08T06:00:00', 1.250),
    (39, 2, '2025-01-08T12:00:00', 1.070),
    (40, 2, '2025-01-08T18:00:00', 1.253),
    (41, 2, '2025-01-09T00:00:00', 0.805),
    (42, 2, '2025-01-09T06:00:00', 0.850),
    (43, 2, '2025-01-09T12:00:00', NULL),
    (44, 2, '2025-01-09T18:00:00', NULL),
    (45, 2, '2025-01-10T00:00:00', 0.721),
    (46, 2, '2025-01-10T06:00:00', 0.640),
    (47, 2, '2025-01-10T12:00:00', 1.150),
    (48, 2, '2025-01-10T18:00:00', 1.046),
    (49, 2, '2025-01-11T00:00:00', 0.791),
    (50, 2, '2025-01-11T06:00:00', 0.716);
GO

INSERT INTO dbo.Readings (reading_id, meter_id, measured_at, energy_kwh)
VALUES
    (51, 2, '2025-01-11T12:00:00', 1.250),
    (52, 2, '2025-01-11T18:00:00', 1.377),
    (53, 2, '2025-01-12T00:00:00', 0.695),
    (54, 2, '2025-01-12T06:00:00', 0.586),
    (55, 2, '2025-01-12T12:00:00', 1.046),
    (56, 2, '2025-01-12T18:00:00', 1.247),
    (57, 3, '2025-01-06T00:00:00', 1.577),
    (58, 3, '2025-01-06T06:00:00', 1.612),
    (59, 3, '2025-01-06T12:00:00', 2.245),
    (60, 3, '2025-01-06T18:00:00', 2.757),
    (61, 3, '2025-01-07T00:00:00', 1.926),
    (62, 3, '2025-01-07T06:00:00', 1.709),
    (63, 3, '2025-01-07T12:00:00', 3.156),
    (64, 3, '2025-01-07T18:00:00', 2.892),
    (65, 3, '2025-01-08T00:00:00', 1.474),
    (66, 3, '2025-01-08T06:00:00', 1.467),
    (67, 3, '2025-01-08T12:00:00', 2.393),
    (68, 3, '2025-01-08T18:00:00', 2.426),
    (69, 3, '2025-01-09T00:00:00', 1.795),
    (70, 3, '2025-01-09T06:00:00', 1.449),
    (71, 3, '2025-01-09T12:00:00', 2.670),
    (72, 3, '2025-01-09T18:00:00', 2.542),
    (73, 3, '2025-01-10T00:00:00', 1.806),
    (74, 3, '2025-01-10T06:00:00', 1.580),
    (75, 3, '2025-01-10T12:00:00', 2.716),
    (76, 3, '2025-01-10T18:00:00', 3.006),
    (77, 3, '2025-01-11T00:00:00', 1.250),
    (78, 3, '2025-01-11T06:00:00', 1.250),
    (79, 3, '2025-01-11T12:00:00', NULL),
    (80, 3, '2025-01-11T18:00:00', 2.233),
    (81, 3, '2025-01-12T00:00:00', NULL),
    (82, 3, '2025-01-12T06:00:00', NULL),
    (83, 3, '2025-01-12T12:00:00', NULL),
    (84, 3, '2025-01-12T18:00:00', NULL);
GO

-- Quick check: expected 4 meters and 84 readings.
SELECT
    (SELECT COUNT(*) FROM dbo.Meters)   AS meter_count,
    (SELECT COUNT(*) FROM dbo.Readings) AS reading_count,
    (SELECT COUNT(*) FROM dbo.Readings WHERE energy_kwh IS NULL) AS missing_count;
GO
