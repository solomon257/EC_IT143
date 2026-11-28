/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_MyFC_ai
PURPOSE: Answers four My Communities questions about the MyFC data set (player payroll, teams and positions).

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/27/2026   AIORLAHA      1. Built this script for EC IT143 deliverable 5.2


RUNTIME: 
0m 1s  (update after you run it)

NOTES: 
Assignment: 5.2 Final Project: My Communities Analysis - Create Answers (IT143, 2026 Block 6).
Source database: MyFC.
Tables used: dbo.tblPlayerDim, dbo.tblPlayerFact, dbo.tblPositionDim, dbo.tblTeamDim.
Each question lists its original author.
 
******************************************************************************************************************/

USE MyFC;
GO

-- Q1: Which players have the highest month-to-date salary for the most recent as-of date, and what team and
--     position does each play? I need the player name, team code, position name, and mtd_salary to review payroll.
-- Author of question: Aondonengen Iorlaha
-- A1: Join players to their team, position and salary rows, keep only the latest as_of_date, and show the top 10.

SELECT TOP (10)
       p.pl_name,
       t.t_code,
       pos.p_name,
       f.as_of_date,
       f.mtd_salary
FROM   dbo.tblPlayerFact   AS f
       INNER JOIN dbo.tblPlayerDim   AS p   ON p.pl_id  = f.pl_id
       INNER JOIN dbo.tblTeamDim     AS t   ON t.t_id   = p.t_id
       INNER JOIN dbo.tblPositionDim AS pos ON pos.p_id = p.p_id
WHERE  f.as_of_date = (SELECT MAX(f2.as_of_date) FROM dbo.tblPlayerFact AS f2)
ORDER BY f.mtd_salary DESC;
GO

-- Q2: What is the total player salary per month?
-- Author of question: Beni-serge TIABATANTOU BOUBOTE (example business question in his 4.3 discussion post)
-- A2: mtd_salary is month-to-date, so for each month I use only the latest as_of_date in that month (adding every
--     date in a month would count the same salary more than once), then sum mtd_salary across all players.

WITH month_end AS
(
    SELECT YEAR(d)  AS salary_year,
           MONTH(d) AS salary_month,
           MAX(d)   AS last_as_of_date
    FROM  (SELECT TRY_CONVERT(date, as_of_date) AS d FROM dbo.tblPlayerFact) AS x
    GROUP BY YEAR(d), MONTH(d)
)
SELECT me.salary_year,
       me.salary_month,
       SUM(f.mtd_salary) AS total_player_salary
FROM   dbo.tblPlayerFact AS f
       INNER JOIN month_end AS me ON TRY_CONVERT(date, f.as_of_date) = me.last_as_of_date
GROUP BY me.salary_year, me.salary_month
ORDER BY me.salary_year, me.salary_month;
GO

-- Q3: Which position has the highest average month-to-date salary across all players? I need to see position
--     name, p_target, average mtd_salary, and player count so the technical director can review position-based pay.
-- Author of question: Aondonengen Iorlaha
-- A3: Average mtd_salary by position with a distinct player count; the highest average is the first row.

SELECT pos.p_name,
       pos.p_target,
       AVG(f.mtd_salary)       AS avg_mtd_salary,
       COUNT(DISTINCT p.pl_id) AS player_count
FROM   dbo.tblPlayerFact AS f
       INNER JOIN dbo.tblPlayerDim   AS p   ON p.pl_id  = f.pl_id
       INNER JOIN dbo.tblPositionDim AS pos ON pos.p_id = p.p_id
GROUP BY pos.p_name, pos.p_target
ORDER BY avg_mtd_salary DESC;
GO

-- Q4: How many players does each team have in each position? I need team code, position name, p_target, and
--     player count so the team manager can compare squad depth by position.
-- Author of question: Aondonengen Iorlaha
-- A4: Count players grouped by team and position.

SELECT t.t_code,
       pos.p_name,
       pos.p_target,
       COUNT(*) AS player_count
FROM   dbo.tblPlayerDim AS p
       INNER JOIN dbo.tblTeamDim     AS t   ON t.t_id   = p.t_id
       INNER JOIN dbo.tblPositionDim AS pos ON pos.p_id = p.p_id
GROUP BY t.t_code, pos.p_name, pos.p_target
ORDER BY t.t_code, pos.p_name;
GO
