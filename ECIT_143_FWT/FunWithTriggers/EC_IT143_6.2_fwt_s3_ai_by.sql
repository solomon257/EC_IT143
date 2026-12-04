/* ============================================================
   Script:  EC_IT143_6.2_fwt_s3_ai_by.sql
   Purpose: Step 3 - Research and test a solution (last modified by)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

-- Source: https://learn.microsoft.com (SUSER_NAME, Transact-SQL)
USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

SELECT SUSER_NAME() AS current_login;
GO

ALTER TABLE dbo.t_w3_schools_customers
    ADD last_modified_by VARCHAR(128) NULL;
GO
