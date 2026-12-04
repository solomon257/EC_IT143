/* ============================================================
   Script:  EC_IT143_6.2_fwt_s4_ai.sql
   Purpose: Step 4 - Create after-update trigger for last_modified_date
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

USE [EC_IT143_DA (EC = Ensign College, DA = Data Analysis)];
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Stop the two triggers from firing each other endlessly (Msg 217)
    IF TRIGGER_NESTLEVEL() > 1 RETURN;

    -- Stamp the current date/time on every row that was just updated
    UPDATE c
    SET    c.last_modified_date = GETDATE()
    FROM   dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
            ON c.CustomerID = i.CustomerID;
END;
GO
