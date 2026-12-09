-- This query shows there are three unique library locations namely: "Central, Eastside, Riverside"

--  This query provides answers to the different branches of the library.
SELECT DISTINCT("branch") FROM "raw_loans";  

-- 1. This provides the loans at each branch in a view.
CREATE VIEW IF NOT EXISTS "central" AS 
    SELECT * FROM "raw_loans" WHERE "branch" = 'Central' ORDER BY "return_date" DESC;

CREATE VIEW IF NOT EXISTS "eastside" AS 
    SELECT * FROM "raw_loans" WHERE "branch" = 'Eastside' ORDER BY "return_date" DESC;

CREATE VIEW IF NOT EXISTS "riverside" AS 
    SELECT * FROM "raw_loans" WHERE "branch" = 'Riverside' ORDER BY "return_date" DESC;

-- 2. The query provides the titles matching '%dragon%'

SELECT "book_title" FROM "raw_loans" WHERE "book_title" LIKE '%dragon%';

-- 3. Count loans per genre Sorted by most popular

SELECT COUNT(*) AS "number of loans","genre" FROM "raw_loans" GROUP BY "genre" ORDER BY 1 DESC;

-- 4. FInd members with more than 3 loans
SELECT COUNT(*) AS "number of loans","member_name","member_email" FROM "raw_loans" GROUP BY "member_name","member_email" HAVING "number of loans" > 3;

-- 5. List currently unreturned books and how many days each is out

SELECT "book_title","member_name",CAST(JULIANDAY('now') - JULIANDAY("loan_date") AS INTEGER) AS "Days in Custody" FROM "raw_loans" WHERE "return_date" IS NULL;


