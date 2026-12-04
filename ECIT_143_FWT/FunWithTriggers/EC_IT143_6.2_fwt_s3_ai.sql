/* ============================================================
   Script:  EC_IT143_6.2_fwt_s3_ai.sql
   Purpose: Step 3 - Research and test a solution (last modified date)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

-- Source: <paste the URL you found>
USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

ALTER TABLE dbo.t_w3_schools_customers
    ADD last_modified_date DATETIME NULL;
GO
