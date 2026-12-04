/* ============================================================
   Script:  EC_IT143_6.2_fwf_s5_ai_last.sql
   Purpose: Step 5 - Create scalar function ufn_get_last_name
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

CREATE FUNCTION dbo.ufn_get_last_name (@full_name VARCHAR(100))
RETURNS VARCHAR(100)
AS
BEGIN
    -- Returns everything after the first space
    RETURN SUBSTRING(@full_name, CHARINDEX(' ', @full_name + ' ') + 1, LEN(@full_name));
END;
GO
