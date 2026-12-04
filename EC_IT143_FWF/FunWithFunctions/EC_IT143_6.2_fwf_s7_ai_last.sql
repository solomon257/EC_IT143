/* ============================================================
   Script:  EC_IT143_6.2_fwf_s7_ai_last.sql
   Purpose: Step 7 - '0 results expected' test (last name)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

WITH compare_cte AS (
    SELECT ContactName,
           SUBSTRING(ContactName, CHARINDEX(' ', ContactName + ' ') + 1, LEN(ContactName)) AS adhoc_last_name,
           dbo.ufn_get_last_name(ContactName)                                              AS udf_last_name
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM compare_cte
WHERE adhoc_last_name <> udf_last_name;
-- Expected: 0 rows
