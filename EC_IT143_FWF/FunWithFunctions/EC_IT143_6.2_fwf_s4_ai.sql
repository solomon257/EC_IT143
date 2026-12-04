/* ============================================================
   Script:  EC_IT143_6.2_fwf_s4_ai.sql
   Purpose: Step 4 - Research and test a solution (first name)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

-- Source: <paste the URL you found, e.g. a Stack Overflow answer>
USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS first_name
FROM dbo.t_w3_schools_customers;
-- Adding + ' ' prevents an error if a name has no space.
