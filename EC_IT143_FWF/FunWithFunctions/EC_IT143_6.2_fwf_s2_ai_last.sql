/* ============================================================
   Script:  EC_IT143_6.2_fwf_s2_ai_last.sql
   Purpose: Step 2 - Begin creating an answer (last name)
   Author:  Aondonengen Iorlaha
   Date:    2026-12-04
   ============================================================ */

-- Where I am: I can already get the first name using the first space.
-- Next step: the last name is everything AFTER the first space, so use
--            SUBSTRING starting at CHARINDEX + 1.
