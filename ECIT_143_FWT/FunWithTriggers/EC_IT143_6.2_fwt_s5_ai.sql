/* ============================================================
   Script:  EC_IT143_6.2_fwt_s5_ai.sql
   Purpose: Step 5 - Test that the trigger works as expected (last modified date)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

-- Before
SELECT CustomerID, ContactName, last_modified_date
FROM dbo.t_w3_schools_customers
WHERE CustomerID IN (1, 2);

-- Fire the trigger
UPDATE dbo.t_w3_schools_customers
SET    City = City
WHERE  CustomerID = 1;

-- After: row 1 should now have a date, row 2 stays NULL
SELECT CustomerID, ContactName, last_modified_date
FROM dbo.t_w3_schools_customers
WHERE CustomerID IN (1, 2);
