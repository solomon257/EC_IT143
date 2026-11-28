/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_ai
PURPOSE: Answers four My Communities questions about the Simpsons data set (family members and card spending).

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/27/2026   AIORLAHA      1. Built this script for EC IT143 deliverable 5.2


RUNTIME: 
0m 1s  (update after you run it)

NOTES: 
Assignment: 5.2 Final Project: My Communities Analysis - Create Answers (IT143, 2026 Block 6).
Source database: Simpsons.
Tables used: dbo.Family_Data, dbo.FBS_Viza_Costmo, dbo.Planet_Express.
Family_Data.Name is matched to FBS_Viza_Costmo.Member_Name and Planet_Express.Card_Member.
Each question lists its original author.
 
******************************************************************************************************************/

USE Simpsons;
GO

-- PRE-CHECK: confirm the names are written the same way in all three tables before trusting the joins below.
SELECT DISTINCT Name        FROM dbo.Family_Data;
SELECT DISTINCT Member_Name FROM dbo.FBS_Viza_Costmo;
SELECT DISTINCT Card_Member FROM dbo.Planet_Express;
GO

-- Q1: How much did each family member spend in total on the Planet Express card, by category? I need the
--     member name, job title, category, and summed Amount to identify spending habits.
-- Author of question: Aondonengen Iorlaha
-- A1: Join Planet Express to Family_Data on name and sum Amount by member and category.

SELECT fd.Name,
       fd.Job_Title,
       pe.Category,
       SUM(pe.Amount) AS total_amount
FROM   dbo.Planet_Express AS pe
       INNER JOIN dbo.Family_Data AS fd ON fd.Name = pe.Card_Member
GROUP BY fd.Name, fd.Job_Title, pe.Category
ORDER BY fd.Name, total_amount DESC;
GO

-- Q2: What is the total debit and credit for each family member on the FBS Viza Costmo card? I need member
--     name, department, total Debit, and total Credit to see who carries the highest net spending.
-- Author of question: Aondonengen Iorlaha
-- A2: Sum Debit and Credit per member; net spending is debit minus credit, highest first.

SELECT fd.Name,
       fd.Department,
       SUM(fbs.Debit)  AS total_debit,
       SUM(fbs.Credit) AS total_credit,
       SUM(ISNULL(fbs.Debit, 0)) - SUM(ISNULL(fbs.Credit, 0)) AS net_spending
FROM   dbo.FBS_Viza_Costmo AS fbs
       INNER JOIN dbo.Family_Data AS fd ON fd.Name = fbs.Member_Name
GROUP BY fd.Name, fd.Department
ORDER BY net_spending DESC;
GO

-- Q3: How many Planet Express transactions did each department's members make? I need department, manager,
--     transaction count, total Amount, and average Amount so the budget analyst can compare spending across
--     departments.
-- Author of question: Aondonengen Iorlaha
-- A3: Join Planet Express to Family_Data and aggregate by department and manager.

SELECT fd.Department,
       fd.Manager,
       COUNT(*)       AS transaction_count,
       SUM(pe.Amount) AS total_amount,
       AVG(pe.Amount) AS avg_amount
FROM   dbo.Planet_Express AS pe
       INNER JOIN dbo.Family_Data AS fd ON fd.Name = pe.Card_Member
GROUP BY fd.Department, fd.Manager
ORDER BY transaction_count DESC;
GO

-- Q4: Which employee spent the most money?
-- Author of question: Beni-serge TIABATANTOU BOUBOTE (example business question in his 4.3 discussion post)
-- A4: Total each card separately in a CTE first (avoids double-counting), add the two card totals for each
--     member (Planet Express Amount + FBS Viza Costmo Debit), and return the top spender (ties included).

WITH pe_totals AS
(
    SELECT Card_Member, SUM(Amount) AS total_amount
    FROM   dbo.Planet_Express
    GROUP BY Card_Member
),
fbs_totals AS
(
    SELECT Member_Name, SUM(Debit) AS total_debit
    FROM   dbo.FBS_Viza_Costmo
    GROUP BY Member_Name
)
SELECT TOP (1) WITH TIES
       fd.Name,
       ISNULL(pe.total_amount, 0)                             AS total_amount,
       ISNULL(fb.total_debit, 0)                              AS total_debit,
       ISNULL(pe.total_amount, 0) + ISNULL(fb.total_debit, 0) AS combined_total
FROM   dbo.Family_Data AS fd
       LEFT JOIN pe_totals  AS pe ON pe.Card_Member = fd.Name
       LEFT JOIN fbs_totals AS fb ON fb.Member_Name = fd.Name
WHERE  pe.Card_Member IS NOT NULL OR fb.Member_Name IS NOT NULL
ORDER BY combined_total DESC;
GO
