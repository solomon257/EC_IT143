/* ============================================================
   Script:  EC_IT143_6.2_fwt_s5_ai_by.sql
   Purpose: Step 5 - Test that the trigger works as expected (last modified by)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

-- Fire both triggers on row 2
UPDATE dbo.t_w3_schools_customers
SET    City = City
WHERE  CustomerID = 2;

-- Row 2 should show a date AND your login; row 1 shows only the date
SELECT CustomerID, ContactName, last_modified_date, last_modified_by
FROM dbo.t_w3_schools_customers
WHERE CustomerID IN (1, 2);
