EC IT143 - W4.2 FINAL PROJECT
Answer-Focused Approach for T-SQL Data Manipulation
Prepared by: Jefferson Espinoza
Date: November 20, 2026

CONTENTS
- W4.2 - Hello World: 9 SQL scripts
- W4.2 - MyFC: 9 SQL scripts
- W4.2 - Simpsons: 9 SQL scripts
Total: 27 SQL scripts (Step 5 has two files: 5.1 and 5.2).

IMPORTANT DATABASE ASSUMPTIONS
1. EC_IT143_DA is the target database where the views, destination tables, and stored procedures are created.
2. MyFC and Simpsons are separate databases on the same SQL Server instance.
3. MyFC contains dbo.tblTeamDim and dbo.tblPlayerDim with the fields documented in the student's MyFC Dataset List.
4. Simpsons contains dbo.Planet_Express with the Card_Member field documented in the student's Simpsons Dataset List.
5. Run the scripts in order within each folder: s1, s2, s3, s4, s5.1, s5.2, s6, s7, s8.
6. Steps 1 and 2 document the question and initial answer. Step 3 is the ad hoc query. Step 4 creates the view. Steps 5.1 and 5.2 create and refine the destination table. Step 6 loads the table. Step 7 creates the stored procedure. Step 8 calls it.

EXECUTION NOTES
- Run each script in SQL Server Management Studio (SSMS) against the same SQL Server instance.
- The scripts use CREATE OR ALTER VIEW and CREATE OR ALTER PROCEDURE, supported by SQL Server 2016 SP1 and later.
- Step 5.1 and Step 5.2 intentionally drop/recreate their destination tables. Running them again will replace those tables.
- Step 6 and Step 7 use TRUNCATE TABLE before INSERT, so they refresh the summary table instead of appending duplicate summary rows.
- In the Simpsons set, a surrogate ID is used as the primary key because Card_Member may contain NULL or repeated values in the source transactions; the grouped summary is one row per card-member value.

GITHUB
Upload the README.txt file and all three project folders to the EC_IT143 repository.
Use the required commit message exactly:
Adding deliverable W4.2.

NOTE
The instructor's Hello World reference images display W8.1 in some window titles, but this assignment's instructions specify W4.2 filenames. The scripts here follow the W4.2 naming convention in the current assignment.
