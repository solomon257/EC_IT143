/* ============================================================
   Script:  EC_IT143_6.2_fwt_s2_ai.sql
   Purpose: Step 2 - Begin creating an answer (last modified date)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

-- Where I am: the table has no column to store a modified date.
-- Next step: add last_modified_date, then use an AFTER UPDATE trigger to fill it.
-- Note: a DEFAULT constraint only fires on INSERT, so it cannot track updates.
