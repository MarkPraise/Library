CREATE TABLE IF NOT EXISTS "members" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "books"(
    "id" INTEGER,
    "title" TEXT NOT NULL,
    "isbn" TEXT NOT NULL,
    "genre" TEXT NOT NULL CHECK("genre" IN ('Sci-Fi','Mystery','Fantasy','History','Memoir')),
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "authors"(
    "id" INTEGER,
    "name" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "authored"(
    "book_id" INTEGER,
    "author_id" INTEGER,
    PRIMARY KEY ("book_id","author_id"),
    FOREIGN KEY("book_id") REFERENCES "books"("id") ON DELETE CASCADE,
    FOREIGN KEY("author_id") REFERENCES "authors"("id") ON DELETE CASCADE
);



CREATE TABLE IF NOT EXISTS "branches"(
    "id" INTEGER,
    "branch" TEXT CHECK("branch" IN ('Central','Eastside','Riverside')),
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "loans" (
    "id" INTEGER,
    "member_id" INTEGER,
    "book_id" INTEGER,
    "branch_id" INTEGER,
    "loan_date" NUMERIC,
    "return_date" NUMERIC CHECK(julianday("return_date") > julianday("loan_date")),
    PRIMARY KEY("id"),
    FOREIGN KEY("member_id") REFERENCES "members"("id") ON DELETE CASCADE,
    FOREIGN KEY("book_id") REFERENCES "books"("id") ON DELETE CASCADE,
    FOREIGN KEY("branch_id") REFERENCES "branches"("id") ON DELETE CASCADE
);