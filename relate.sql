-- This query list loan as member,book_title, and authors name

SELECT "members"."name" AS "member_name","books"."title" AS "book_title" ,"authors"."name" AS "author_name"
FROM "loans" 
JOIN "members" ON "members"."id" = "loans"."member_id" 
JOIN "books" ON "books"."id" = "loans"."book_id"
JOIN "authored" ON "authored"."book_id" = "loans"."book_id"
JOIN "authors" ON "authored"."author_id" = "authors"."id";

--  list of books that have not been borrowed
SELECT "title" FROM "books" JOIN
(SELECT "id" FROM "books"
EXCEPT
SELECT "book_id" FROM "loans") AS "tt"
ON "tt"."id" = "books"."id";

-- Authors in both Sci-Fi and Fantasy

SELECT "name" FROM "authors" JOIN "authored" ON "authored"."author_id" = "authors"."id" JOIN "books" ON "books"."id" = "authored"."book_id" WHERE "genre" = 'Sci-Fi'
INTERSECT
SELECT "name" FROM "authors" JOIN "authored" ON "authored"."author_id" = "authors"."id" JOIN "books" ON "books"."id" = "authored"."book_id" WHERE "genre" = 'Fantasy';

-- Members who borrowed from every branch

SELECT "name" FROM "members" JOIN 
(SELECT "member_id" FROM "loans" WHERE "branch_id" = 1
INTERSECT
SELECT "member_id" FROM "loans" WHERE "branch_id" = 2
INTERSECT
SELECT "member_id" FROM "loans" WHERE "branch_id" = 3) AS "tt"
ON "tt"."member_id" = "members"."id";


-- members who borrowe this year but not last year
