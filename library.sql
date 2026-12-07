-- Community Library project: seed data for the denormalized raw_loans table
-- Run in SQLite:  sqlite3 library.db < library_seed.sql
-- Data is fictional. "Today" in the scenario is 2026-12-07.

DROP TABLE IF EXISTS raw_loans;

CREATE TABLE raw_loans (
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

INSERT INTO raw_loans VALUES
-- 2025 (last year)
('2025-01-10','2025-01-22','Ben Okoro','ben.okoro@example.com','Dune','Frank Herbert','Sci-Fi','9781000000003','Central'),
('2025-02-03','2025-02-15','Chloe Martin','chloe.martin@example.com','Gone Girl','Gillian Flynn','Mystery','9781000000007','Riverside'),
('2025-03-12','2025-03-20','Diego Ramirez','diego.ramirez@example.com','The Hobbit','J.R.R. Tolkien','Fantasy','9781000000008','Eastside'),
('2025-04-01','2025-04-30','Esther Kim','esther.kim@example.com','Sapiens','Yuval Noah Harari','History','9781000000010','Central'),
('2025-05-17','2025-05-25','Farid Haddad','farid.haddad@example.com','Dragon Keeper','Carole Wilkinson','Fantasy','9781000000001','Riverside'),
('2025-06-02','2025-06-12','Amina Yusuf','amina.yusuf@example.com','A Wizard of Earthsea','Ursula K. Le Guin','Fantasy','9781000000004','Central'),
('2025-07-08','2025-07-19','Ben Okoro','ben.okoro@example.com','Good Omens','Terry Pratchett, Neil Gaiman','Fantasy','9781000000002','Eastside'),
('2025-08-14','2025-08-20','Chloe Martin','chloe.martin@example.com','Educated','Tara Westover','Memoir','9781000000009','Central'),
('2025-09-09','2025-09-30','Diego Ramirez','diego.ramirez@example.com','The Martian','Andy Weir','Sci-Fi','9781000000012','Riverside'),
('2025-10-21','2025-11-01','Farid Haddad','farid.haddad@example.com','The Left Hand of Darkness','Ursula K. Le Guin','Sci-Fi','9781000000005','Eastside'),
('2025-11-11','2025-11-24','Esther Kim','esther.kim@example.com','Project Hail Mary','Andy Weir','Sci-Fi','9781000000006','Riverside'),
('2025-12-05','2025-12-15','Amina Yusuf','amina.yusuf@example.com','Dragon Rider','Cornelia Funke','Fantasy','9781000000011','Eastside'),
-- 2026 (this year), returned loans
('2026-01-06','2026-01-15','Amina Yusuf','amina.yusuf@example.com','Dune','Frank Herbert','Sci-Fi','9781000000003','Central'),
('2026-01-20','2026-02-02','Ben Okoro','ben.okoro@example.com','Dragon Keeper','Carole Wilkinson','Fantasy','9781000000001','Riverside'),
('2026-02-09','2026-02-18','Chloe Martin','chloe.martin@example.com','The Hobbit','J.R.R. Tolkien','Fantasy','9781000000008','Central'),
('2026-02-25','2026-03-20','Diego Ramirez','diego.ramirez@example.com','Gone Girl','Gillian Flynn','Mystery','9781000000007','Eastside'),
('2026-03-03','2026-03-10','Grace Liu','grace.liu@example.com','Educated','Tara Westover','Memoir','9781000000009','Central'),
('2026-03-15','2026-03-27','Amina Yusuf','amina.yusuf@example.com','The Left Hand of Darkness','Ursula K. Le Guin','Sci-Fi','9781000000005','Riverside'),
('2026-04-04','2026-04-12','Esther Kim','esther.kim@example.com','Dragon Rider','Cornelia Funke','Fantasy','9781000000011','Central'),
('2026-04-18','2026-05-12','Grace Liu','grace.liu@example.com','Sapiens','Yuval Noah Harari','History','9781000000010','Eastside'),
('2026-05-06','2026-05-16','Ben Okoro','ben.okoro@example.com','The Martian','Andy Weir','Sci-Fi','9781000000012','Central'),
('2026-05-21','2026-06-01','Henry Adams','henry.adams@example.com','Project Hail Mary','Andy Weir','Sci-Fi','9781000000006','Riverside'),
('2026-06-08','2026-06-19','Chloe Martin','chloe.martin@example.com','A Wizard of Earthsea','Ursula K. Le Guin','Fantasy','9781000000004','Eastside'),
('2026-06-25','2026-07-04','Amina Yusuf','amina.yusuf@example.com','Good Omens','Terry Pratchett, Neil Gaiman','Fantasy','9781000000002','Central'),
('2026-07-10','2026-07-22','Henry Adams','henry.adams@example.com','Dune','Frank Herbert','Sci-Fi','9781000000003','Central'),
('2026-07-29','2026-08-05','Grace Liu','grace.liu@example.com','Dragon Keeper','Carole Wilkinson','Fantasy','9781000000001','Riverside'),
('2026-08-12','2026-08-26','Diego Ramirez','diego.ramirez@example.com','The Hobbit','J.R.R. Tolkien','Fantasy','9781000000008','Central'),
('2026-08-30','2026-09-15','Ben Okoro','ben.okoro@example.com','Dragon Rider','Cornelia Funke','Fantasy','9781000000011','Eastside'),
('2026-09-07','2026-09-14','Esther Kim','esther.kim@example.com','Gone Girl','Gillian Flynn','Mystery','9781000000007','Riverside'),
('2026-09-19','2026-10-02','Henry Adams','henry.adams@example.com','The Martian','Andy Weir','Sci-Fi','9781000000012','Eastside'),
('2026-10-05','2026-10-12','Chloe Martin','chloe.martin@example.com','The Left Hand of Darkness','Ursula K. Le Guin','Sci-Fi','9781000000005','Central'),
('2026-10-14','2026-10-27','Amina Yusuf','amina.yusuf@example.com','Educated','Tara Westover','Memoir','9781000000009','Riverside'),
('2026-11-02','2026-11-12','Esther Kim','esther.kim@example.com','The Hobbit','J.R.R. Tolkien','Fantasy','9781000000008','Central'),
('2026-11-20','2026-11-28','Grace Liu','grace.liu@example.com','The Martian','Andy Weir','Sci-Fi','9781000000012','Central'),
-- 2026, still out (return_date NULL); days out as of 2026-12-07 in comments
('2026-10-20',NULL,'Diego Ramirez','diego.ramirez@example.com','Sapiens','Yuval Noah Harari','History','9781000000010','Central'),      -- 48 days, overdue
('2026-11-05',NULL,'Grace Liu','grace.liu@example.com','Good Omens','Terry Pratchett, Neil Gaiman','Fantasy','9781000000002','Eastside'),   -- 32 days, overdue
('2026-11-18',NULL,'Ben Okoro','ben.okoro@example.com','Project Hail Mary','Andy Weir','Sci-Fi','9781000000006','Riverside'),              -- 19 days, overdue
('2026-11-25',NULL,'Henry Adams','henry.adams@example.com','A Wizard of Earthsea','Ursula K. Le Guin','Fantasy','9781000000004','Central'), -- 12 days, not overdue
('2026-12-01',NULL,'Amina Yusuf','amina.yusuf@example.com','Dragon Keeper','Carole Wilkinson','Fantasy','9781000000001','Eastside'),       -- 6 days
('2026-12-04',NULL,'Chloe Martin','chloe.martin@example.com','Dragon Rider','Cornelia Funke','Fantasy','9781000000011','Riverside');       -- 3 days

-- Quick sanity checks
SELECT COUNT(*) AS total_loans FROM raw_loans;                       -- expect 40
SELECT COUNT(*) AS open_loans  FROM raw_loans WHERE return_date IS NULL; -- expect 6
