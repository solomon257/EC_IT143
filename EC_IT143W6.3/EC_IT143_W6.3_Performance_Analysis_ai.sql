/* ============================================================
   File:    EC_IT143_W6.3_Performance_Analysis_xx.sql
   Course:  IT143 | Assignment 6.3 Performance Analysis
   Purpose: Use execution plans and missing index recommendations
            to improve two queries in AdventureWorks2022.
   Steps:   Turn on Actual Execution Plan (Ctrl+M) before running.
   ============================================================ */

USE AdventureWorks2022;
GO

/* ------------------------------------------------------------
   RESET: remove the indexes so the script can be re-run
   ------------------------------------------------------------ */
DROP INDEX IF EXISTS IX_Address_City ON Person.Address;
DROP INDEX IF EXISTS IX_SalesOrderDetail_CarrierTrackingNumber ON Sales.SalesOrderDetail;
GO


/* ============================================================
   QUERY 1: Person.Address (unindexed character field: City)
   ============================================================ */

-- Step 1: Query that triggers the missing index recommendation
SELECT *
FROM Person.Address AS pa
WHERE pa.City = 'Bothell';
GO
-- BEFORE: Estimated Subtree Cost = 0.217106
-- Plan: Index Scan (NonClustered) + Key Lookup
-- Missing Index recommendation: Impact 91.0545 on Person.Address (City)

-- Step 2: Create the index recommended by SQL Server
CREATE NONCLUSTERED INDEX IX_Address_City
ON Person.Address (City);
GO

-- Step 3: Re-run the query to compare performance
SELECT *
FROM Person.Address AS pa
WHERE pa.City = 'Bothell';
GO
-- AFTER: Estimated Subtree Cost = 0.0305711
-- Plan: Index Seek (NonClustered) on IX_Address_City
-- Result: cost reduced by about 86%


/* ============================================================
   QUERY 2: Sales.SalesOrderDetail (unindexed character field:
            CarrierTrackingNumber)
   ============================================================ */

-- Step 1: Query that triggers the missing index recommendation
SELECT *
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber = '4911-403C-98';
GO
-- BEFORE: Estimated Subtree Cost = 1.07359
-- Plan: Scan, with a missing index recommendation on CarrierTrackingNumber

-- Step 2: Create the index recommended by SQL Server
CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
ON Sales.SalesOrderDetail (CarrierTrackingNumber);
GO

-- Step 3: Re-run the query to compare performance
SELECT *
FROM Sales.SalesOrderDetail AS sod
WHERE sod.CarrierTrackingNumber = '4911-403C-98';
GO
-- AFTER: Estimated Subtree Cost = 0.0255944
-- Plan: Index Seek
-- Result: cost reduced by about 98%