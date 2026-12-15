DROP VIEW "overdue_loans";
CREATE VIEW "overdue_loans" AS
    SELECT "name","email" FROM "loans" 
    JOIN "members" ON "members"."id" = "loans"."member_id"
    WHERE "return_date" IS NULL and (CAST(julianday(DATE('now')) AS INTEGER) - CAST(julianday("loan_date") AS INTEGER)) > 14;

DROP VIEW "book_popularity";
CREATE VIEW "book_popularity" AS
    SELECT "title","popularity_score" FROM "books" 
    JOIN
    (SELECT "book_id",COUNT("book_id") OVER(PARTITION BY "book_id" ORDER BY "book_id") AS "popularity_score" 
    FROM "loans") ON "book_id" = "id"; 


