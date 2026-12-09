----------------------------------------------------------------------
-- Deleting data inside a table using TRUNCATE TABLE command
----------------------------------------------------------------------
-- It can be used only on tables that no other table references
TRUNCATE TABLE books_authors;
TRUNCATE TABLE books_categories;
TRUNCATE TABLE books_sales;
TRUNCATE TABLE books_restocks;


-- It cannot be used on a table that another table references
TRUNCATE TABLE books;
-- Error: cannot truncate a table referenced in a foreign key constraint



----------------------------------------------------------------------
-- Deleting data inside a table using DELETE command
----------------------------------------------------------------------
DELETE FROM books_discounts; --has no IDENTITY column, so there's no counter to reset

DELETE FROM books;
ALTER TABLE books ALTER COLUMN book_id RESTART WITH 1;

DELETE FROM publishers;
ALTER TABLE publishers ALTER COLUMN publisher_id RESTART WITH 1;

DELETE FROM series;
ALTER TABLE series ALTER COLUMN series_id RESTART WITH 1;

DELETE FROM authors;
ALTER TABLE authors ALTER COLUMN author_id RESTART WITH 1;

DELETE FROM categories;
ALTER TABLE categories ALTER COLUMN category_id RESTART WITH 1;

DELETE FROM discounts;
ALTER TABLE discounts ALTER COLUMN discount_id RESTART WITH 1;

DELETE FROM sales;
ALTER TABLE sales ALTER COLUMN sale_id RESTART WITH 1;

DELETE FROM restocks;
ALTER TABLE restocks ALTER COLUMN restock_id RESTART WITH 1;



----------------------------------------------------------------------
-- deleting a table in the database
----------------------------------------------------------------------

-- 1. Drop junction tables first as they reference books and other top-level tables
DROP TABLE books_authors;
DROP TABLE books_categories;
DROP TABLE books_sales;
DROP TABLE books_discounts;
DROP TABLE books_restocks;

-- 2. Drop core books table before publishers and series tables as it references them
DROP TABLE books;
DROP TABLE publishers;
DROP TABLE series;

-- 3. Drop other top-level parent tables
DROP TABLE authors;
DROP TABLE categories;
DROP TABLE discounts;
DROP TABLE sales;
DROP TABLE restocks;

-- 4. Drop the trigger functions (PostgreSQL keeps them after their tables are dropped)
DROP FUNCTION trg__books_discounts__one_active();
DROP FUNCTION trg__discounts__one_active();



----------------------------------------------------------------------
--To delete the database
----------------------------------------------------------------------

-- PostgreSQL has no USE command, and a database cannot be dropped while you are connected to it.
-- Connect to another database (for example postgres) and run:
-- DROP DATABASE bookstore;
