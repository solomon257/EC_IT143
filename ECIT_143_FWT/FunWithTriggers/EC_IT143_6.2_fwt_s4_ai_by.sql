/* ============================================================
   Script:  EC_IT143_6.2_fwt_s4_ai_by.sql
   Purpose: Step 4 - Create after-update trigger for last_modified_by
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified_by
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Stop the two triggers from firing each other endlessly (Msg 217)
    IF TRIGGER_NESTLEVEL() > 1 RETURN;

    -- Record the login that made the change on every updated row
    UPDATE c
    SET    c.last_modified_by = SUSER_NAME()
    FROM   dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
            ON c.CustomerID = i.CustomerID;
END;
GO
