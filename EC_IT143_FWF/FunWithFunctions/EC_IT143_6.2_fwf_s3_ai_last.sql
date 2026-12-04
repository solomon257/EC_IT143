/* ============================================================
   Script:  EC_IT143_6.2_fwf_s3_ai_last.sql
   Purpose: Step 3 - Ad hoc query for last name
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT ContactName,
       SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName)) AS last_name
FROM dbo.t_w3_schools_customers;
