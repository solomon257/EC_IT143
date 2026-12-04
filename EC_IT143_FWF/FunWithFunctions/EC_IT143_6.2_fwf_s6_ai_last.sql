/* ============================================================
   Script:  EC_IT143_6.2_fwf_s6_ai_last.sql
   Purpose: Step 6 - Compare UDF results to ad hoc query (last name)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT ContactName,
       SUBSTRING(ContactName, CHARINDEX(' ', ContactName + ' ') + 1, LEN(ContactName)) AS adhoc_last_name,
       dbo.ufn_get_last_name(ContactName)                                              AS udf_last_name
FROM dbo.t_w3_schools_customers;
