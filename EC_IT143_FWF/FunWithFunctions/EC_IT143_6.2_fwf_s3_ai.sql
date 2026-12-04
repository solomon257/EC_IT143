/* ============================================================
   Script:  EC_IT143_6.2_fwf_s3_ai.sql
   Purpose: Step 3 - Ad hoc query for first name
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS first_name
FROM dbo.t_w3_schools_customers;
