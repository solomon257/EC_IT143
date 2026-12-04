/* ============================================================
   Script:  EC_IT143_6.2_fwf_s6_ai.sql
   Purpose: Step 6 - Compare UDF results to ad hoc query (first name)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS adhoc_first_name,
       dbo.ufn_get_first_name(ContactName)                      AS udf_first_name
FROM dbo.t_w3_schools_customers;
