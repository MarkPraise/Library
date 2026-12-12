-- Write the members data into the members table
INSERT INTO "members"("name","email")
SELECT DISTINCT "member_name" AS "name", "member_email" AS "email" FROM "raw_loans";

CREATE TABLE IF NOT EXISTS "staging" (
  loan_date    TEXT,
  return_date  TEXT,
  member_name  TEXT,
  member_email TEXT,
  book_title   TEXT,
  author_name  TEXT,
  genre        TEXT,
  isbn         TEXT,
  branch       TEXT
);

-- Splits the comma- separated author_name column into rows in the row_loans
WITH RECURSIVE split("loan_date","return_date","member_name","member_email","book_title","author_name","genre","isbn","branch")
AS(
    SELECT "loan_date","return_date","member_name","member_email","book_title",SUBSTR("author_name",1,INSTR(TRIM("author_name")||',',',')-1),"genre","isbn","branch" FROM "raw_loans"
    UNION ALL
    SELECT "loan_date","return_date","member_name","member_email","book_title",SUBSTR("author_name",INSTR(TRIM("author_name"),',')+1),"genre","isbn","branch" FROM "raw_loans"    
    WHERE INSTR("author_name",',') != 0
)
INSERT INTO "staging"("loan_date","return_date","member_name","member_email","book_title","author_name","genre","isbn","branch")
SELECT "loan_date","return_date","member_name","member_email","book_title",TRIM("author_name"),"genre","isbn","branch" FROM "split";    

-- Drop data from the raw_loans table and insert all of the data in the staging table into the raw_loans table
DELETE FROM "raw_loans";
INSERT INTO "raw_loans"
SELECT "loan_date","return_date","member_name","member_email","book_title","author_name","genre","isbn","branch" FROM "staging";


DROP TABLE "staging";


-- insert data into the books table
INSERT INTO "books"("title","isbn","genre")
SELECT DISTINCT "book_title","isbn","genre" FROM "raw_loans"; 

-- insert data into the authors table
INSERT INTO "authors"("name")
SELECT DISTINCT "author_name" FROM "raw_loans";


-- inserting data into the joint "authored" Table
WITH "authored_data" AS (
    SELECT "books"."id","authors"."id" FROM (SELECT  DISTINCT "author_name","book_title" FROM "raw_loans") AS "auth_book" JOIN "books" ON "books"."title"="auth_book"."book_title" JOIN "authors" ON "authors"."name" = "auth_book"."author_name"
)
INSERT INTO "authored"("book_id","author_id")
SELECT * FROM "authored_data";

-- inserting data into "branches"
INSERT INTO "branches"("branch")
SELECT DISTINCT "branch" FROM "raw_loans";

-- insert data into the "loans" table
WITH "loan_data" AS (
    SELECT "members"."id", "books"."id", "branches"."id", "loan_date","return_date" 
    FROM (SELECT * FROM "raw_loans") AS "loan" 
    JOIN "members" ON "members"."name" = "loan"."member_name" 
    JOIN  "books" ON "books"."title" = "loan"."book_title"
    JOIN "branches" ON "branches"."branch" = "loan"."branch"
)
INSERT INTO "loans"("member_id", "book_id", "branch_id", "loan_date","return_date")
SELECT * FROM "loan_data";

-- INSERT TWO NEW USERS
INSERT INTO "members"("name","email")
VALUES
('Josh','Josh.amupitan@gmail.com'),
('Adoyi','Adoyi.idoko@gmail.com'),
('King','king.charles@gmail.com');

-- insert two new mwmbers
INSERT INTO "loans"("member_id","book_id","branch_id","loan_date","return_date")
VALUES
(
    (SELECT "id" FROM "members" WHERE "name" = 'Esther Kim'),(SELECT "id" FROM "books" WHERE "title" = 'Good Omens'),(SELECT "id" FROM "branches" WHERE "branch" = 'Central'),DATE(CURRENT_TIMESTAMP),NULL
),
(
    (SELECT "id" FROM "members" WHERE "name" = 'Esther Kim'),(SELECT "id" FROM "books" WHERE "title" = 'Educated'),(SELECT "id" FROM "branches" WHERE "branch" = 'Riverside'),DATE(CURRENT_TIMESTAMP), NULL
);

-- Update the raw_loans table, marking a loan that was returned today.
UPDATE "raw_loans" SET "return_date" = DATE(CURRENT_TIMESTAMP) WHERE "member_name" = 'Amina Yusuf' AND "return_date" IS NULL;

-- prepare the members table for soft deletion
ALTER TABLE "members"
ADD COLUMN "deleted" INTEGER CHECK("deleted" IN (0,1));

-- block loan if the book has already been borrowed and not returned
CREATE TRIGGER "block_loan"
BEFORE INSERT ON "loans"
FOR EACH ROW
BEGIN
    SELECT
        CASE
            WHEN EXISTS (
                SELECT * FROM "loans" WHERE "book_id" = NEW."book_id" AND "return_date" IS NULL
            )
            THEN RAISE(ABORT,'This book already exists in the loans table')
        END;
END;
    
-- log deletion of a member, Since the members table has a deleted column that shows a particular member has been deleted then there is a need to display all active members in a view, thus:

CREATE VIEW "active_members" AS 
SELECT "id","name","email" FROM "members";

-- This trigger updates the members and soft deletes the the member in the "members" table

CREATE TRIGGER log_deleted_members
INSTEAD OF DELETE ON "active_members"
FOR EACH ROW
BEGIN
    UPDATE "members" SET "deleted" = 1 WHERE "id" = OLD."id";
END; 