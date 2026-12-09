-- ============================================================================
-- 1. UPDATE DEMONSTRATIONS
-- ============================================================================

-- 1A. Pearson Education raises all its prices by 5% (from today)
-- BEFORE:
SELECT book_id, title, retail_price_per_book, wholesale_price_per_book
FROM books
WHERE publisher_id = 10;

-- ACTION: the new price is calculated from the old one
UPDATE books
SET retail_price_per_book = retail_price_per_book * 1.05,
    wholesale_price_per_book = wholesale_price_per_book * 1.05
WHERE publisher_id = 10; -- Pearson Education

-- AFTER: new prices; past sales and deliveries keep the prices recorded in books_sales and books_restocks
SELECT book_id, title, retail_price_per_book, wholesale_price_per_book
FROM books
WHERE publisher_id = 10;


-- 1B. Update missing (NULL) publisher contact details and announced book info
-- BEFORE: inspecting both publishers and books tables
SELECT *
FROM publishers;

SELECT book_id, title, publication_date, retail_price_per_book, wholesale_price_per_book
FROM books
WHERE publication_date IS NULL OR retail_price_per_book IS NULL OR wholesale_price_per_book IS NULL;

-- ACTION: updating missing information
UPDATE publishers
SET phone = '+61386974900', email = 'info@hardiegrant.com', website = 'https://www.hardiegrant.com/'
WHERE publisher_id = 11; -- Hardie Grant Books

UPDATE books
SET publication_date = '2026-12-10'
WHERE book_id = 6; -- Tiger's Mouth (previously NULL publication_date)

UPDATE books
SET retail_price_per_book = 45.00, wholesale_price_per_book = 28.00
WHERE book_id = 51; -- Simplify Your Life (announced prices for 2027 release)

-- AFTER: checking
SELECT *
FROM publishers;

SELECT book_id, title, publication_date, retail_price_per_book, wholesale_price_per_book
FROM books
WHERE book_id IN (6, 51);



-- ============================================================================
-- 2. ON DELETE SET NULL DEMONSTRATION (series -> books)
-- ============================================================================

-- BEFORE: Series 4 ('If He Had Been with Me') is linked to Books 38 and 39
SELECT book_id, title, series_id, order_in_series
FROM books
WHERE series_id = 4;

-- ACTION: Delete Series 4; child books must remain with series_id set to NULL
DELETE FROM series
WHERE series_id = 4;

-- AFTER: Series 4 is removed (0 rows), while Books 38 & 39 remain with series_id = NULL
SELECT *
FROM series;

SELECT book_id, title, series_id, order_in_series
FROM books
WHERE book_id IN (38, 39);

-- Cleanup: without a series, the position in the series means nothing
UPDATE books
SET order_in_series = NULL
WHERE book_id IN (38, 39);

SELECT book_id, title, series_id, order_in_series
FROM books
WHERE book_id IN (38, 39);



-- ============================================================================
-- 3. ON DELETE CASCADE DEMONSTRATIONS
--    (sales -> books_sales, discounts -> books_discounts)
-- ============================================================================

-- 3A. Deleting Sale 144 automatically deletes its line items in books_sales
-- BEFORE:
SELECT *
FROM sales;

SELECT *
FROM books_sales
WHERE sale_id = 144;

-- ACTION:
DELETE FROM sales
WHERE sale_id = 144;

-- AFTER (both queries return 0 rows):
SELECT *
FROM sales
WHERE sale_id = 144;

SELECT *
FROM books_sales
WHERE sale_id = 144;


-- 3B. Deleting Discount 5 (future Pre-Holiday Clearance) cascades to books_discounts
-- BEFORE:
SELECT *
FROM discounts;

SELECT *
FROM books_discounts
WHERE discount_id = 5;

-- ACTION:
DELETE FROM discounts
WHERE discount_id = 5;

-- AFTER:
SELECT *
FROM discounts;

SELECT *
FROM books_discounts
WHERE discount_id = 5;


-- 3C. Deleting Restock 6 cascades to books_restocks
-- BEFORE:
SELECT *
FROM restocks;

SELECT *
FROM books_restocks
WHERE restock_id = 6;


-- ACTION:
DELETE FROM restocks
WHERE restock_id = 6;

-- AFTER:
SELECT *
FROM restocks;

SELECT *
FROM books_restocks
WHERE restock_id = 6;



-- ============================================================================
-- 4. ON DELETE NO ACTION
-- ============================================================================

-- 4A. Fails with FK conflict: Publisher 11 is referenced by books
DELETE FROM publishers
WHERE publisher_id = 11;

-- 4B. Fails with FK conflict: Author 2 is referenced by books_authors
DELETE FROM authors
WHERE author_id = 2;

-- 4C. Fails with FK conflict: Book 1 is referenced by junction tables
DELETE FROM books
WHERE book_id = 1;

-- 4D. Fails with FK conflict: Category 1 ('Fiction') has child subcategories
DELETE FROM categories
WHERE category_id = 1;