USE LibraryDB;

---------------------------------------------------------
-- 1. Simple View: List all books with category names
---------------------------------------------------------
CREATE OR REPLACE VIEW view_books_with_categories AS
SELECT b.book_id, b.title, c.category_name
FROM Books b
JOIN Categories c ON b.category_id = c.category_id;

-- Usage
SELECT * FROM view_books_with_categories;

---------------------------------------------------------
-- 2. View showing members who borrowed books
---------------------------------------------------------
CREATE OR REPLACE VIEW view_members_with_loans AS
SELECT m.member_id, m.full_name, b.title, l.issue_date, l.return_date
FROM Members m
JOIN Loans l ON m.member_id = l.member_id
JOIN Books b ON b.book_id = l.book_id;

-- Usage
SELECT * FROM view_members_with_loans;

---------------------------------------------------------
-- 3. View with a filter (borrowed books not returned)
---------------------------------------------------------
CREATE OR REPLACE VIEW view_pending_returns AS
SELECT m.full_name, b.title, l.issue_date
FROM Members m
JOIN Loans l ON m.member_id = l.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

-- Usage
SELECT * FROM view_pending_returns;

---------------------------------------------------------
-- 4. Aggregation View (books per category)
---------------------------------------------------------
CREATE OR REPLACE VIEW view_books_per_category AS
SELECT c.category_name, COUNT(*) AS total_books
FROM Books b
JOIN Categories c ON b.category_id = c.category_id
GROUP BY c.category_name;

-- Usage
SELECT * FROM view_books_per_category;

---------------------------------------------------------
-- 5. Security View (Hide sensitive columns)
---------------------------------------------------------
CREATE OR REPLACE VIEW view_members_public AS
SELECT member_id, full_name
FROM Members;

-- Usage
SELECT * FROM view_members_public;

---------------------------------------------------------
-- 6. Dropping a view (example)
---------------------------------------------------------
-- DROP VIEW view_members_public;
