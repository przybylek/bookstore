-- PostgreSQL: run this script while connected to the bookstore database.

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO publishers (name, phone, email, website)
VALUES 
    ('Penguin Random House', '+441206256000', 'customersupport@penguinrandomhouse.co.uk', 'https://www.penguin.co.uk/'), --1
    ('HarperCollins', '+441413063100', 'enquiries@harpercollins.co.uk', 'https://harpercollins.co.uk/'), --2
    ('Simon & Schuster', '+18002232336', 'customerservice@simonandschuster.com', 'https://www.simonandschuster.com/'), --3
    ('Hachette Book Group', '+18007590190', 'customer.service@hbgusa.com', 'https://www.hachettebookgroup.com/'), --4
    ('Macmillan Publishers', '+18883308477', 'customerservice@macmillan.com', 'https://www.macmillan.com/'), --5
    ('Sourcebooks', '+18007270129', 'info@sourcebooks.com', 'https://www.sourcebooks.com/'), --6
    ('Kensington Publishing', NULL, 'customercare@kensingtonbooks.com', 'https://www.kensingtonbooks.com/'), --7; Phone number unknown
    ('Bloomsbury Publishing', '+442076315600', NULL, 'https://www.bloomsbury.com/'), --8; Email unknown
    ('Chronicle Books', '+18007590190', 'hello@chroniclebooks.com', NULL), --9; Website unknown
    ('Pearson Education', NULL, 'support@pearson.com', NULL), --10; Two info unknown
	('Hardie Grant Books', NULL, NULL, NULL); --11; Example to be deleted/updated; NO ACTION


INSERT INTO series (name)
VALUES
    ('The Lord of the Rings'), --1
    ('Shaw'), --2
	('Harry Potter'), --3
	('If He Had Been with Me'); --4; Example to be deleted/updated; SET NULL

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO books (
    isbn, title, publication_date, paperback, language, 
    pages, weight, order_in_series, retail_price_per_book, 
    wholesale_price_per_book, publisher_id, series_id
)
VALUES
    -- Publisher 1: Penguin Random House (IDs 1–20)
    ('9780345339706', 'The Fellowship of the Ring', '1986-08-12', TRUE, 'en', 480, 350, 1, 45.00, 22.00, 1, 1), -- 1
    ('9780593500491', 'The Two Towers', '2022-07-05', TRUE, 'en', 416, 363, 2, 50.00, 30.00, 1, 1), -- 2
    ('9780593500507', 'The Return of the King', '2022-07-05', TRUE, 'en', 512, 338, 3, 55.00, 33.00, 1, 1), -- 3
    ('9781807847371', 'The Odyssey', '2027-03-04', FALSE, 'en', 552, 750, NULL, 95.00, 60.00, 1, NULL), -- 4; Announced book with a future publication date
    ('9780140455113', 'The Republic', '2007-05-31', TRUE, 'en', 480, 330, NULL, 85.00, 55.00, 1, NULL), -- 5
    ('9780241877425', 'Tiger''s Mouth', NULL, TRUE, 'en', 320, 289, NULL, 74.00, 58.00, 1, NULL), -- 6; Book with an unknown publication date
    ('9780141439518', 'Pride and Prejudice', '2003-01-30', TRUE, 'en', 480, 320, NULL, 32.00, 19.00, 1, NULL), -- 7
    ('9780593135204', 'Project Hail Mary', '2021-05-04', TRUE, 'en', 496, 380, NULL, 45.00, 29.00, 1, NULL), -- 8
    ('9780141036144', '1984', '2008-07-03', TRUE, 'en', 336, 240, NULL, 34.00, 20.00, 1, NULL), -- 9
    ('9780441569595', 'Neuromancer', '2000-07-01', TRUE, 'en', 288, 225, NULL, 36.00, 22.00, 1, NULL), -- 10
    ('9780307744432', 'The Night Circus', '2012-09-18', TRUE, 'en', 528, 390, NULL, 40.00, 25.00, 1, NULL), -- 11
    ('9781984806734', 'Beach Read', '2020-05-19', TRUE, 'en', 384, 310, NULL, 38.00, 23.00, 1, NULL), -- 12
    ('9781101974520', 'Men Without Women', '2018-02-06', TRUE, 'en', 240, 210, NULL, 39.00, 24.00, 1, NULL), -- 13
    ('9780385737951', 'The Maze Runner', '2010-10-26', TRUE, 'en', 384, 315, NULL, 35.00, 21.00, 1, NULL), -- 14
    ('9780399226908', 'The Very Hungry Caterpillar', '1994-03-23', FALSE, 'en', 26, 180, NULL, 29.00, 17.00, 1, NULL), -- 15
    ('9781607749769', 'Women in Science: 50 Fearless Pioneers', '2016-07-26', FALSE, 'en', 128, 490, NULL, 54.00, 35.00, 1, NULL), -- 16
    ('9780553380163', 'A Brief History of Time', '1998-09-01', TRUE, 'en', 212, 230, NULL, 46.00, 30.00, 1, NULL), -- 17
    ('9780307887894', 'The Lean Startup', '2011-09-13', FALSE, 'en', 336, 540, NULL, 68.00, 45.00, 1, NULL), -- 18
    ('9780141991955', 'Braiding Sweetgrass', '2020-09-03', TRUE, 'en', 408, 340, NULL, 44.00, 27.00, 1, NULL), -- 19
    ('9780140135152', 'Ways of Seeing', '2008-11-27', TRUE, 'en', 176, 205, NULL, 36.00, 22.00, 1, NULL), -- 20

    -- Publisher 2: HarperCollins (IDs 21–25)
    ('9781405271974', 'The Owl Who Was Afraid of the Dark', '2025-06-05', TRUE, 'en', 128, 250, NULL, 35.00, 25.00, 2, NULL), -- 21
    ('9780007458424', 'The Hobbit', '2013-08-29', TRUE, 'en', 368, 410, NULL, 38.00, 20.00, 2, NULL), -- 22
    ('880780459X', 'To Kill a Mockingbird', '1982-12-01', FALSE, 'en', 376, 621, NULL, 115.00, 76.00, 2, NULL), -- 23; Book with isbn10 with an X check character
    ('9780062316097', 'Sapiens: A Brief History of Humankind', '2015-02-10', FALSE, 'en', 464, 710, NULL, 78.00, 52.00, 2, NULL), -- 24
    ('9780060555665', 'The Intelligent Investor', '2006-02-21', TRUE, 'en', 640, 520, NULL, 62.00, 40.00, 2, NULL), -- 25

    -- Publisher 3: Simon & Schuster (IDs 26–31)
    ('9781668207109', 'Bloodlines: A Memoir', '2026-10-22', FALSE, 'en', 320, NULL, NULL, 85.00, 60.50, 3, NULL), -- 26
    ('9781982176860', 'Steve Jobs', '2021-10-05', FALSE, 'en', 672, 908, NULL, 75.00, 51.00, 3, NULL), -- 27
    ('0316769177', 'The Catcher in the Rye', '2001-01-30', TRUE, 'en', 277, 215, NULL, 45.00, 30.00, 3, NULL), -- 28; Book with isbn10
    ('9781982115982', 'Pet Sematary', '2019-03-05', TRUE, 'en', 416, 360, NULL, 42.00, 28.00, 3, NULL), -- 29
    ('9781476753836', 'Salt, Fat, Acid, Heat', '2017-04-25', FALSE, 'en', 480, 1250, NULL, 98.00, 65.00, 3, NULL), -- 30
    ('9781501121470', 'Prisoners of Geography', '2016-10-11', TRUE, 'en', 320, 290, NULL, 42.00, 26.00, 3, NULL), -- 31

    -- Publisher 4: Hachette Book Group (IDs 32–33)
    ('9781538701140', 'The Whole Truth', '2019-08-27', TRUE, 'en', 496, 543, 1, 40.00, 30.00, 4, 2), -- 32
    ('9781538737811', 'Deliver Us from Evil', '2021-08-03', TRUE, 'en', 464, 500, 2, 42.00, 30.00, 4, 2), -- 33
    
    -- Publisher 5: Macmillan Publishers (IDs 34–36)
    ('9781250301703', 'The Silent Patient', '2019-02-05', TRUE, 'en', 368, 432, NULL, 38.00, 20.00, 5, NULL), -- 34
    ('9781250495976', 'The Nightingale', '2015-02-03', TRUE, 'en', NULL, NULL, NULL, 47.00, 27.50, 5, NULL), -- 35; No information on both pages and weight
    ('9780374533557', 'Thinking, Fast and Slow', '2013-04-02', TRUE, 'en', 512, 430, NULL, 49.00, 31.00, 5, NULL), -- 36

    -- Publisher 6: Sourcebooks (IDs 37–39)
    ('9781728296166', 'Never Lie', '2023-12-01', TRUE, 'en', 304, 345, NULL, 35.50, 20.00, 6, NULL), -- 37
    ('9781728205489', 'If He Had Been with Me', '2019-11-01', TRUE, 'en', 400, 450, 1, 40.99, 30.00, 6, 4), -- 38
    ('9781728276229', 'If Only I Had Told Her', '2024-02-01', TRUE, 'en', 416, 461, 2, 52.99, 40.00, 6, 4), -- 39

    -- Publisher 7: Kensington Publishing (IDs 40–41)
    ('9781496715869', 'The Orphan Collector', '2020-08-04', TRUE, 'en', 400, 489, NULL, 38.95, 20.50, 7, NULL), -- 40
    ('9781496715883', 'The Lost Girls of Willowbrook', '2022-08-30', TRUE, 'en', 384, 400, NULL, 36.95, 20.50, 7, NULL), -- 41

    -- Publisher 8: Bloomsbury Publishing (IDs 42–45)
    ('9781408855652', 'Harry Potter and the Philosopher''s Stone', '2014-09-01', TRUE, 'en', 352, 434, 1, 34.99, 20.99, 8, 3), -- 42
    ('9781408855669', 'Harry Potter and the Chamber of Secrets', '2014-09-01', TRUE, 'en', 384, 453, 2, 34.99, 20.99, 8, 3), -- 43
    ('9781408855676', 'Harry Potter and the Prisoner of Azkaban', '2014-09-01', TRUE, 'en', 480, 512, 3, 36.00, 21.00, 8, 3), -- 44
    ('9781408855683', 'Harry Potter and the Goblet of Fire', '2014-09-01', TRUE, 'en', 640, 709, 4, 40.00, 25.00, 8, 3), -- 45

    -- Publisher 9: Chronicle Books (IDs 46–47)
    ('9781452179612', 'The Worst-Case Scenario Survival Handbook', '2019-04-30', TRUE, 'en', 328, 456, NULL, 38.95, 21.50, 9, NULL), -- 46
    ('9781452110585', 'I Could Pee on This: And Other Poems by Cats', '2012-08-15', FALSE, 'en', 112, 345, NULL, 32.95, 20.50, 9, NULL), -- 47

    -- Publisher 10: Pearson Education (IDs 48–49)
    ('9780131103627', 'The C Programming Language', '1988-03-22', TRUE, 'en', NULL, 540, NULL, 105.00, 65.00, 10, NULL), -- 48; No information on pages
    ('9780134685991', 'Effective Java', '2017-12-27', TRUE, 'en', 412, NULL, NULL, 104.99, 68.00, 10, NULL), -- 49; No information on weight
    
    -- Publisher 11: Hardie Grant Books (IDs 50–51)
    ('9781964786599', 'The Seasonal Herbalist: A Companion for Somatic Self-Care', '2026-12-01', FALSE, 'en', 176, 558, NULL, 110.00, 75.00, 11, NULL), -- 50
    ('9781800656963', 'Simplify Your Life', '2027-03-30', FALSE, 'en', 112, 512, NULL, NULL, NULL, 11, NULL); -- 51; Announced book with a future publication date and unknown prices


---------------------------------------------------------------------------------------
-- Adding new batch of books from the publishers to reflect a more natural scenario --
---------------------------------------------------------------------------------------
INSERT INTO books (
    isbn, title, publication_date, paperback, language, 
    pages, weight, order_in_series, retail_price_per_book, 
    wholesale_price_per_book, publisher_id, series_id
)
VALUES
    -- Publisher 1: Penguin Random House (IDs 52–54)
    ('9781984806758', 'People We Meet on Vacation', '2021-05-11', TRUE, 'en', 400, 450, NULL, 40.00, 25.00, 1, NULL), -- 52 (Emily Henry)
    ('9780140449334', 'Meditations', '2006-05-30', TRUE, 'en', 304, 235, NULL, 34.00, 20.00, 1, NULL),                -- 53 (Marcus Aurelius)
    ('9781101912379', 'The Silk Roads: A New History of the World', '2017-03-07', TRUE, 'en', 672, 560, NULL, 48.00, 30.00, 1, NULL), -- 54 (Peter Frankopan)

    -- Publisher 2: HarperCollins (IDs 55–59)
    ('0008789401', 'Blind Date with a Book', '2026-04-23', TRUE, 'en', 384, 410, NULL, 38.00, 24.00, 2, NULL),        -- 55 (Emily Kerr)
    ('000865347X', 'Read Between the Lines', '2025-06-19', TRUE, 'en', 384, 405, NULL, 38.00, 24.00, 2, NULL),        -- 56 (Emily Kerr)
    ('0008433607', 'Meet Me Under the Northern Lights', '2022-03-03', TRUE, 'en', 384, 409, NULL, 38.00, 24.00, 2, NULL), -- 57 (Emily Kerr)
    ('9780062457714', 'The Subtle Art of Not Giving a F*ck', '2016-09-13', FALSE, 'en', 224, 380, NULL, 55.00, 34.00, 2, NULL), -- 58 (Mark Manson)
    ('9780061963940', 'The Art of War', '2009-10-13', TRUE, 'en', 272, 220, NULL, 32.00, 19.00, 2, NULL),             -- 59 (Sun Tzu)

    -- Publisher 3: Simon & Schuster (IDs 60–64)
    ('9781444720693', 'Carrie', '2024-04-04', TRUE, 'en', 242, 280, NULL, 42.00, 28.00, 3, NULL),                     -- 60 (Stephen King)
    ('9780345806789', 'The Shining', '2024-09-03', TRUE, 'en', 675, 723, NULL, 52.00, 38.00, 3, NULL),                -- 61 (Stephen King)
    ('9781444707861', 'It', '2023-05-04', TRUE, 'en', 1067, 1145, NULL, 68.00, 48.00, 3, NULL),                       -- 62 (Stephen King)
    ('9781982137274', 'The 7 Habits of Highly Effective People', '2020-05-19', TRUE, 'en', 464, 420, NULL, 46.00, 28.00, 3, NULL), -- 63 (Stephen R. Covey)
    ('9780743226721', '1776', '2006-05-23', TRUE, 'en', 400, 490, NULL, 45.00, 27.00, 3, NULL),                       -- 64 (David McCullough)

    -- Publisher 4: Hachette Book Group (IDs 65–68)
    ('9781783966028', 'The Power of Geography', '2021-10-19', TRUE, 'en', 320, 295, NULL, 44.00, 27.00, 4, NULL),     -- 65 (Tim Marshall)
    ('9780061353246', 'Predictably Irrational', '2010-04-27', TRUE, 'en', 384, 320, NULL, 42.00, 25.00, 4, NULL),     -- 66 (Dan Ariely)
    ('9780345476098', 'The Guns of August', '2004-08-03', TRUE, 'en', 608, 450, NULL, 46.00, 28.00, 4, NULL),         -- 67 (Barbara W. Tuchman)
    ('9780062868930', 'The Guest List', '2020-06-02', TRUE, 'en', 330, 310, NULL, 39.00, 23.50, 4, NULL),             -- 68 (Lucy Foley)

    -- Publisher 5: Macmillan Publishers (IDs 69–72)
    ('9781250178602', 'The Four Winds', '2021-02-02', FALSE, 'en', 464, 680, NULL, 58.00, 36.00, 5, NULL),             -- 69 (Kristin Hannah)
    ('9780143115267', 'Nudge', '2009-02-24', TRUE, 'en', 320, 285, NULL, 43.00, 26.00, 5, NULL),                      -- 70 (Richard H. Thaler & Cass R. Sunstein)
    ('9780374530716', 'Sophie''s World', '2007-03-20', TRUE, 'en', 544, 460, NULL, 45.00, 27.00, 5, NULL),            -- 71 (Jostein Gaarder)
    ('9780143127741', 'The Body Keeps the Score', '2015-09-29', TRUE, 'en', 464, 410, NULL, 47.00, 29.00, 5, NULL),   -- 72 (Bessel van der Kolk)

    -- Publisher 6: Sourcebooks (IDs 73–75)
    ('9781538742570', 'The Housemaid', '2022-08-23', TRUE, 'en', 336, 305, NULL, 36.99, 21.50, 6, NULL),              -- 73 (Freida McFadden)
    ('9780062943514', 'The Diamond Eye', '2022-03-29', TRUE, 'en', 448, 395, NULL, 41.00, 25.00, 6, NULL),            -- 74 (Kate Quinn)
    ('9780593128480', 'A Deadly Education', '2020-09-29', TRUE, 'en', 336, 315, NULL, 38.50, 23.00, 6, NULL),         -- 75 (Naomi Novik)

    -- Publisher 7: Kensington Publishing (IDs 76–78)
    ('9780758294005', 'What She Left Behind', '2013-12-31', TRUE, 'en', 368, 340, NULL, 37.95, 21.00, 7, NULL),       -- 76 (Ellen Marie Wiseman)
    ('9780062654199', 'The Alice Network', '2017-06-06', TRUE, 'en', 528, 445, NULL, 42.00, 25.00, 7, NULL),          -- 77 (Kate Quinn)
    ('9780525620785', 'Mexican Gothic', '2020-06-30', TRUE, 'en', 320, 295, NULL, 39.50, 23.50, 7, NULL),             -- 78 (Silvia Moreno-Garcia)

    -- Publisher 8: Bloomsbury Publishing (IDs 79–81; Completing Harry Potter series_id = 3)
    ('9781408855690', 'Harry Potter and the Order of the Phoenix', '2014-09-01', TRUE, 'en', 816, 690, 5, 44.00, 27.00, 8, 3), -- 79 (J.K. Rowling)
    ('9781408855706', 'Harry Potter and the Half-Blood Prince', '2014-09-01', TRUE, 'en', 560, 545, 6, 44.00, 27.00, 8, 3),    -- 80 (J.K. Rowling)
    ('9781408855713', 'Harry Potter and the Deathly Hallows', '2014-09-01', TRUE, 'en', 640, 610, 7, 46.00, 28.50, 8, 3),      -- 81 (J.K. Rowling)

    -- Publisher 9: Chronicle Books (IDs 82–84)
    ('9781452100517', 'The Art of Pixar', '2011-06-29', FALSE, 'en', 320, 1420, NULL, 95.00, 62.00, 9, NULL),          -- 82 (Amid Amidi)
    ('9780761169253', 'Steal Like an Artist', '2012-02-28', TRUE, 'en', 160, 220, NULL, 33.00, 19.50, 9, NULL),       -- 83 (Austin Kleon)
    ('9781607742739', 'Flour Water Salt Yeast', '2012-09-25', FALSE, 'en', 272, 1180, NULL, 82.00, 52.00, 9, NULL),    -- 84 (Ken Forkish)

    -- Publisher 10: Pearson Education (IDs 85–87)
    ('9780132350884', 'Clean Code', '2008-08-01', TRUE, 'en', 464, 720, NULL, 112.00, 72.00, 10, NULL),               -- 85 (Robert C. Martin)
    ('9780201633610', 'Design Patterns: Elements of Reusable Object-Oriented Software', '1994-10-31', FALSE, 'en', 416, 790, NULL, 125.00, 82.00, 10, NULL), -- 86 (Gamma, Helm, Johnson, Vlissides)
    ('9780135957059', 'The Pragmatic Programmer', '2019-09-13', FALSE, 'en', 352, 680, NULL, 118.00, 76.00, 10, NULL), -- 87 (Andrew Hunt & David Thomas)

    -- Publisher 11: Hardie Grant Books (IDs 88–90)
    ('9781452101248', 'Plenty', '2011-03-29', FALSE, 'en', 288, 1130, NULL, 85.00, 54.00, 11, NULL),                   -- 88 (Yotam Ottolenghi)
    ('9781607749165', 'Ottolenghi Simple', '2018-10-16', FALSE, 'en', 320, 1150, NULL, 88.00, 56.00, 11, NULL),        -- 89 (Yotam Ottolenghi)
    ('9780525510314', 'Entangled Life', '2020-05-12', TRUE, 'en', 368, 340, NULL, 44.00, 27.00, 11, NULL);            -- 90 (Merlin Sheldrake)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO authors (first_name, last_name)
VALUES
    ('J.R.R.', 'Tolkien'),              -- 1
    (NULL, 'Homer'),                    -- 2; A mononymous author
    (NULL, 'Plato'),                    -- 3; A mononymous author
    ('Lucy', 'Tan'),                    -- 4
    ('Jill', 'Tomlinson'),              -- 5
    ('Harper', 'Lee'),                  -- 6
    ('Joe', 'Manganiello'),             -- 7
    ('Walter', 'Isaacson'),             -- 8
    ('J.D.', 'Salinger'),               -- 9
    ('David', 'Baldacci'),              -- 10
    ('Alex', 'Michaelides'),            -- 11
    ('Kristin', 'Hannah'),              -- 12
    ('Freida', 'McFadden'),             -- 13
    ('Laura', 'Nowlin'),                -- 14
    ('Ellen Marie', 'Wiseman'),         -- 15
    ('J.K.', 'Rowling'),                -- 16
    ('Joshua', 'Piven'),                -- 17
    ('David', 'Borgenicht'),            -- 18
    ('Francesco', 'Marciuliano'),       -- 19
    ('Brian W.', 'Kernighan'),          -- 20
    ('Dennis M.', 'Ritchie'),           -- 21
    ('Joshua', 'Bloch'),                -- 22
    ('Kristen', 'Caissie'),             -- 23
    ('Sarah', 'Dolan'),                 -- 24
    ('Mary', 'Lambert'),                -- 25
    ('Jane', 'Austen'),                 -- 26
    ('Andy', 'Weir'),                   -- 27
    ('George', 'Orwell'),               -- 28
    ('William', 'Gibson'),              -- 29
    ('Stephen', 'King'),                -- 30
    ('Erin', 'Morgenstern'),            -- 31
    ('Emily', 'Henry'),                 -- 32
    ('Haruki', 'Murakami'),             -- 33
    ('James', 'Dashner'),               -- 34
    ('Eric', 'Carle'),                  -- 35
    ('Rachel', 'Ignotofsky'),           -- 36
    ('Yuval Noah', 'Harari'),           -- 37
    ('Stephen', 'Hawking'),             -- 38
    ('Daniel', 'Kahneman'),             -- 39
    ('Eric', 'Ries'),                   -- 40
    ('Benjamin', 'Graham'),             -- 41
    ('Samin', 'Nosrat'),                -- 42
    ('Robin Wall', 'Kimmerer'),         -- 43
    ('Tim', 'Marshall'),                -- 44
    ('John', 'Berger');                 -- 45


----------------------------------------------------------------
-- Adding new authors of the new batch of books --
----------------------------------------------------------------
INSERT INTO authors (first_name, last_name)
VALUES
    ('Marcus', 'Aurelius'),      -- 46 (Book 53)
    ('Peter', 'Frankopan'),      -- 47 (Book 54)
    ('Emily', 'Kerr'),           -- 48 (Books 55, 56, 57)
    ('Mark', 'Manson'),          -- 49 (Book 58)
    ('Sun', 'Tzu'),              -- 50 (Book 59)
    ('Stephen R.', 'Covey'),     -- 51 (Book 63)
    ('David', 'McCullough'),     -- 52 (Book 64)
    ('Dan', 'Ariely'),           -- 53 (Book 66)
    ('Barbara W.', 'Tuchman'),   -- 54 (Book 67)
    ('Lucy', 'Foley'),           -- 55 (Book 68)
    ('Richard H.', 'Thaler'),    -- 56 (Book 70 co-author)
    ('Cass R.', 'Sunstein'),     -- 57 (Book 70 co-author)
    ('Jostein', 'Gaarder'),      -- 58 (Book 71)
    ('Bessel', 'van der Kolk'),  -- 59 (Book 72)
    ('Kate', 'Quinn'),           -- 60 (Books 74, 77)
    ('Naomi', 'Novik'),          -- 61 (Book 75)
    ('Silvia', 'Moreno-Garcia'), -- 62 (Book 78)
    ('Amid', 'Amidi'),           -- 63 (Book 82)
    ('Austin', 'Kleon'),         -- 64 (Book 83)
    ('Ken', 'Forkish'),          -- 65 (Book 84)
    ('Robert C.', 'Martin'),     -- 66 (Book 85)
    ('Erich', 'Gamma'),          -- 67 (Book 86 co-author)
    ('Richard', 'Helm'),         -- 68 (Book 86 co-author)
    ('Ralph', 'Johnson'),        -- 69 (Book 86 co-author)
    ('John', 'Vlissides'),       -- 70 (Book 86 co-author)
    ('Andrew', 'Hunt'),          -- 71 (Book 87 co-author)
    ('David', 'Thomas'),         -- 72 (Book 87 co-author)
    ('Yotam', 'Ottolenghi'),     -- 73 (Books 88, 89)
    ('Merlin', 'Sheldrake');     -- 74 (Book 90)


INSERT INTO books_authors (book_id, author_id, author_order)
VALUES
    -- Publisher 1: Penguin Random House (Books 1–20)
    (1, 1, 1),   -- The Fellowship of the Ring -> J.R.R. Tolkien
    (2, 1, 1),   -- The Two Towers -> J.R.R. Tolkien
    (3, 1, 1),   -- The Return of the King -> J.R.R. Tolkien
    (4, 2, 1),   -- The Odyssey -> Homer
    (5, 3, 1),   -- The Republic -> Plato
    (6, 4, 1),   -- Tiger's Mouth -> Lucy Tan
    (7, 26, 1),  -- Pride and Prejudice -> Jane Austen
    (8, 27, 1),  -- Project Hail Mary -> Andy Weir
    (9, 28, 1),  -- 1984 -> George Orwell
    (10, 29, 1), -- Neuromancer -> William Gibson
    (11, 31, 1), -- The Night Circus -> Erin Morgenstern
    (12, 32, 1), -- Beach Read -> Emily Henry
    (13, 33, 1), -- Men Without Women -> Haruki Murakami
    (14, 34, 1), -- The Maze Runner -> James Dashner
    (15, 35, 1), -- The Very Hungry Caterpillar -> Eric Carle
    (16, 36, 1), -- Women in Science: 50 Fearless Pioneers -> Rachel Ignotofsky
    (17, 38, 1), -- A Brief History of Time -> Stephen Hawking
    (18, 40, 1), -- The Lean Startup -> Eric Ries
    (19, 43, 1), -- Braiding Sweetgrass -> Robin Wall Kimmerer
    (20, 45, 1), -- Ways of Seeing -> John Berger

    -- Publisher 2: HarperCollins (Books 21–25)
    (21, 5, 1),  -- The Owl Who Was Afraid of the Dark -> Jill Tomlinson
    (22, 1, 1),  -- The Hobbit -> J.R.R. Tolkien
    (23, 6, 1),  -- To Kill a Mockingbird -> Harper Lee
    (24, 37, 1), -- Sapiens: A Brief History of Humankind -> Yuval Noah Harari
    (25, 41, 1), -- The Intelligent Investor -> Benjamin Graham

    -- Publisher 3: Simon & Schuster (Books 26–31)
    (26, 7, 1),  -- Bloodlines: A Memoir -> Joe Manganiello
    (27, 8, 1),  -- Steve Jobs -> Walter Isaacson
    (28, 9, 1),  -- The Catcher in the Rye -> J.D. Salinger
    (29, 30, 1), -- Pet Sematary -> Stephen King
    (30, 42, 1), -- Salt, Fat, Acid, Heat -> Samin Nosrat
    (31, 44, 1), -- Prisoners of Geography -> Tim Marshall

    -- Publisher 4: Hachette Book Group (Books 32–33)
    (32, 10, 1), -- The Whole Truth -> David Baldacci
    (33, 10, 1), -- Deliver Us from Evil -> David Baldacci

    -- Publisher 5: Macmillan Publishers (Books 34–36)
    (34, 11, 1), -- The Silent Patient -> Alex Michaelides
    (35, 12, 1), -- The Nightingale -> Kristin Hannah
    (36, 39, 1), -- Thinking, Fast and Slow -> Daniel Kahneman

    -- Publisher 6: Sourcebooks (Books 37–39)
    (37, 13, 1), -- Never Lie -> Freida McFadden
    (38, 14, 1), -- If He Had Been with Me -> Laura Nowlin
    (39, 14, 1), -- If Only I Had Told Her -> Laura Nowlin

    -- Publisher 7: Kensington Publishing (Books 40–41)
    (40, 15, 1), -- The Orphan Collector -> Ellen Marie Wiseman
    (41, 15, 1), -- The Lost Girls of Willowbrook -> Ellen Marie Wiseman

    -- Publisher 8: Bloomsbury Publishing (Books 42–45)
    (42, 16, 1), -- Harry Potter and the Philosopher's Stone -> J.K. Rowling
    (43, 16, 1), -- Harry Potter and the Chamber of Secrets -> J.K. Rowling
    (44, 16, 1), -- Harry Potter and the Prisoner of Azkaban -> J.K. Rowling
    (45, 16, 1), -- Harry Potter and the Goblet of Fire -> J.K. Rowling

    -- Publisher 9: Chronicle Books (Books 46–47)
    (46, 17, 1), -- The Worst-Case Scenario Survival Handbook -> Joshua Piven (Lead)
    (46, 18, 2), -- The Worst-Case Scenario Survival Handbook -> David Borgenicht (Second)
    (47, 19, 1), -- I Could Pee on This: And Other Poems by Cats -> Francesco Marciuliano

    -- Publisher 10: Pearson Education (Books 48–49)
    (48, 20, 1), -- The C Programming Language -> Brian W. Kernighan (Lead)
    (48, 21, 2), -- The C Programming Language -> Dennis M. Ritchie (Second)
    (49, 22, 1), -- Effective Java -> Joshua Bloch

    -- Publisher 11: Hardie Grant Books (Books 50–51)
    (50, 23, 1), -- The Seasonal Herbalist -> Kristen Caissie (Lead)
    (50, 24, 2), -- The Seasonal Herbalist -> Sarah Dolan (Second)
    (51, 25, 1); -- Simplify Your Life -> Mary Lambert


--------------------------------------------------------------------------------------------
-- Matching new books to their authors --
--------------------------------------------------------------------------------------------
INSERT INTO books_authors (book_id, author_id, author_order)
VALUES
    -- Publisher 1: Penguin Random House (Books 52–54)
    (52, 32, 1), -- People We Meet on Vacation -> Emily Henry (existing #32)
    (53, 46, 1), -- Meditations -> Marcus Aurelius
    (54, 47, 1), -- The Silk Roads: A New History of the World -> Peter Frankopan

    -- Publisher 2: HarperCollins (Books 55–59)
    (55, 48, 1), -- Blind Date with a Book -> Emily Kerr
    (56, 48, 1), -- Read Between the Lines -> Emily Kerr
    (57, 48, 1), -- Meet Me Under the Northern Lights -> Emily Kerr
    (58, 49, 1), -- The Subtle Art of Not Giving a F*ck -> Mark Manson
    (59, 50, 1), -- The Art of War -> Sun Tzu

    -- Publisher 3: Simon & Schuster (Books 60–64)
    (60, 30, 1), -- Carrie -> Stephen King (existing #30)
    (61, 30, 1), -- The Shining -> Stephen King (existing #30)
    (62, 30, 1), -- It -> Stephen King (existing #30)
    (63, 51, 1), -- The 7 Habits of Highly Effective People -> Stephen R. Covey
    (64, 52, 1), -- 1776 -> David McCullough

    -- Publisher 4: Hachette Book Group (Books 65–68)
    (65, 44, 1), -- The Power of Geography -> Tim Marshall (existing #44)
    (66, 53, 1), -- Predictably Irrational -> Dan Ariely
    (67, 54, 1), -- The Guns of August -> Barbara W. Tuchman
    (68, 55, 1), -- The Guest List -> Lucy Foley

    -- Publisher 5: Macmillan Publishers (Books 69–72)
    (69, 12, 1), -- The Four Winds -> Kristin Hannah (existing #12)
    (70, 56, 1), -- Nudge -> Richard H. Thaler (Lead)
    (70, 57, 2), -- Nudge -> Cass R. Sunstein (Second)
    (71, 58, 1), -- Sophie's World -> Jostein Gaarder
    (72, 59, 1), -- The Body Keeps the Score -> Bessel van der Kolk

    -- Publisher 6: Sourcebooks (Books 73–75)
    (73, 13, 1), -- The Housemaid -> Freida McFadden (existing #13)
    (74, 60, 1), -- The Diamond Eye -> Kate Quinn
    (75, 61, 1), -- A Deadly Education -> Naomi Novik

    -- Publisher 7: Kensington Publishing (Books 76–78)
    (76, 15, 1), -- What She Left Behind -> Ellen Marie Wiseman (existing #15)
    (77, 60, 1), -- The Alice Network -> Kate Quinn
    (78, 62, 1), -- Mexican Gothic -> Silvia Moreno-Garcia

    -- Publisher 8: Bloomsbury Publishing (Books 79–81)
    (79, 16, 1), -- Harry Potter and the Order of the Phoenix -> J.K. Rowling (existing #16)
    (80, 16, 1), -- Harry Potter and the Half-Blood Prince -> J.K. Rowling (existing #16)
    (81, 16, 1), -- Harry Potter and the Deathly Hallows -> J.K. Rowling (existing #16)

    -- Publisher 9: Chronicle Books (Books 82–84)
    (82, 63, 1), -- The Art of Pixar -> Amid Amidi
    (83, 64, 1), -- Steal Like an Artist -> Austin Kleon
    (84, 65, 1), -- Flour Water Salt Yeast -> Ken Forkish

    -- Publisher 10: Pearson Education (Books 85–87)
    (85, 66, 1), -- Clean Code -> Robert C. Martin
    (86, 67, 1), -- Design Patterns -> Erich Gamma (Lead)
    (86, 68, 2), -- Design Patterns -> Richard Helm (Second)
    (86, 69, 3), -- Design Patterns -> Ralph Johnson (Third)
    (86, 70, 4), -- Design Patterns -> John Vlissides (Fourth)
    (87, 71, 1), -- The Pragmatic Programmer -> Andrew Hunt (Lead)
    (87, 72, 2), -- The Pragmatic Programmer -> David Thomas (Second)

    -- Publisher 11: Hardie Grant Books (Books 88–90)
    (88, 73, 1), -- Plenty -> Yotam Ottolenghi
    (89, 73, 1), -- Ottolenghi Simple -> Yotam Ottolenghi
    (90, 74, 1); -- Entangled Life -> Merlin Sheldrake

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- LEVEL 1: IDs 1–3
INSERT INTO categories (name, parent_id)
VALUES
	('Fiction', NULL), --1
	('Non-Fiction', NULL), --2
	('Children''s', NULL); --3

-- LEVEL 2: IDs 4–32
INSERT INTO categories (name, parent_id)
VALUES
	-- Under Fiction (1)
    ('Classics', 1),                                    -- 4
    ('Crime & Thrillers', 1),                           -- 5
    ('Fantasy', 1),                                     -- 6
    ('Historical Fiction', 1),                          -- 7
    ('Horror', 1),                                      -- 8
    ('Literary Fiction', 1),                            -- 9
    ('Romance', 1),                                     -- 10
    ('Science Fiction', 1),                             -- 11
    ('Short Stories', 1),                               -- 12

    -- Under Non-Fiction (2)
    ('Art, Design & Architecture', 2),                  -- 13
    ('Biography & Memoir', 2),                          -- 14
    ('Business & Economics', 2),                        -- 15
    ('Food & Drink', 2),                                -- 16
    ('Health & Wellbeing', 2),                          -- 17
    ('History', 2),                                     -- 18
    ('Humour', 2),                                      -- 19
    ('Nature & Environment', 2),                        -- 20
    ('Philosophy & Religion', 2),                       -- 21
    ('Politics & Current Affairs', 2),                  -- 22
    ('Popular Science & Tech', 2),                      -- 23
    ('Psychology', 2),                                  -- 24
    ('Sport', 2),                                       -- 25
    ('Travel', 2),                                      -- 26
    ('True Crime', 2),                                  -- 27

    -- Under Children's (3)
    ('Picture Books (Ages 0-5)', 3),                    -- 28
    ('Early Readers (Ages 5-8)', 3),                    -- 29
    ('Middle Grade (Ages 9-12)', 3),                    -- 30
    ('Young Adult (Ages 12+)', 3),                      -- 31
    ('Children''s Non-Fiction', 3);                     -- 32

-- LEVEL 3: IDs 33–69
INSERT INTO categories (name, parent_id)
VALUES
    -- Under Fiction / Classics (4)
    ('Ancient & Classical', 4),                         -- 33
    ('19th Century Classics', 4),                       -- 34
    ('Modern Classics', 4),                             -- 35

    -- Under Fiction / Crime & Thrillers (5)
    ('Cosy Crime', 5),                                  -- 36
    ('Espionage', 5),                                   -- 37
    ('Psychological Thrillers', 5),                     -- 38

    -- Under Fiction / Fantasy (6)
    ('Epic Fantasy', 6),                                -- 39
    ('Romantasy', 6),                                   -- 40
    ('Urban Fantasy', 6),                               -- 41

   -- Under Fiction / Historical Fiction (7)
    ('Ancient & Medieval', 7),                          -- 42
    ('World War I & II', 7),                            -- 43

    -- Under Fiction / Romance (10)
    ('Contemporary Romance', 10),                       -- 44
    ('Historical Romance', 10),                         -- 45

    -- Under Fiction / Science Fiction (11)
    ('Cyberpunk', 11),                                  -- 46
    ('Dystopian', 11),                                  -- 47
    ('Space Opera', 11),                                -- 48

    -- Under Non-Fiction / Biography & Memoir (14)
    ('Celebrity & Entertainment', 14),                  -- 49
    ('Personal Memoirs', 14),                           -- 50
    ('Tech & Business Leaders', 14),                    -- 51

    -- Under Non-Fiction / Business & Economics (15)
    ('Entrepreneurship & Startups', 15),                -- 52
    ('Personal Finance', 15),                           -- 53

    -- Under Non-Fiction / Food & Drink (16)
    ('Baking & Desserts', 16),                          -- 54
    ('Cooking Fundamentals', 16),                       -- 55

    -- Under Non-Fiction / Health & Wellbeing (17)
    ('Holistic & Herbal Health', 17),                   -- 56
    ('Personal Development', 17),                       -- 57

    -- Under Non-Fiction / History (18)
    ('Ancient History', 18),                            -- 58
    ('Modern & World History', 18),                     -- 59

    -- Under Non-Fiction / Philosophy & Religion (21)
    ('Ancient Philosophy', 21),                         -- 60
    ('Ethics & Modern Thought', 21),                    -- 61

    -- Under Non-Fiction / Popular Science & Tech (23)
    ('Computing & Programming', 23),                    -- 62
    ('Physics & Space', 23),                            -- 63

    -- Under Children's / Early Readers (Ages 5-8) (29)
    ('Animal Stories', 29),                             -- 64

    -- Under Children's / Middle Grade (Ages 9-12) (30)
    ('Puffin Classics', 30),                            -- 65
    ('Fantasy & Magic', 30),                            -- 66

    -- Under Children's / Young Adult (Ages 12+) (31)
    ('Dystopian', 31),                                  -- 67 (Same name as ID 47, allowed under different parent)
    ('Fantasy', 31),                                    -- 68 (Same name as ID 6, allowed under different parent)
    ('Romance', 31);                                    -- 69 (Same name as ID 10, allowed under different parent)


INSERT INTO books_categories (book_id, category_id)
VALUES
    -- Publisher 1: Penguin Random House (Books 1–20)
    (1, 39), (1, 35),           -- The Fellowship of the Ring -> Epic Fantasy, Modern Classics
    (2, 39),                    -- The Two Towers -> Epic Fantasy
    (3, 39),                    -- The Return of the King -> Epic Fantasy
    (4, 33),                    -- The Odyssey -> Ancient & Classical
    (5, 60),                    -- The Republic -> Ancient Philosophy
    (6, 9),                     -- Tiger's Mouth -> Literary Fiction
    (7, 34), (7, 45),           -- Pride and Prejudice -> 19th Century Classics, Historical Romance
    (8, 48),                    -- Project Hail Mary -> Space Opera
    (9, 47), (9, 35),           -- 1984 -> Fiction / Dystopian, Modern Classics
    (10, 46),                   -- Neuromancer -> Cyberpunk
    (11, 40),                   -- The Night Circus -> Romantasy
    (12, 44),                   -- Beach Read -> Contemporary Romance
    (13, 12), (13, 9),          -- Men Without Women -> Short Stories, Literary Fiction
    (14, 67),                   -- The Maze Runner -> Children's / YA / Dystopian
    (15, 28),                   -- The Very Hungry Caterpillar -> Picture Books (Ages 0-5)
    (16, 32),                   -- Women in Science -> Children's Non-Fiction
    (17, 63),                   -- A Brief History of Time -> Physics & Space
    (18, 52),                   -- The Lean Startup -> Entrepreneurship & Startups
    (19, 20),                   -- Braiding Sweetgrass -> Nature & Environment
    (20, 13),                   -- Ways of Seeing -> Art, Design & Architecture

    -- Publisher 2: HarperCollins (Books 21–25)
    (21, 64),                   -- The Owl Who Was Afraid of the Dark -> Animal Stories
    (22, 39), (22, 65), (22, 66), -- The Hobbit -> Epic Fantasy, Puffin Classics, Fantasy & Magic
    (23, 35), (23, 9),          -- To Kill a Mockingbird -> Modern Classics, Literary Fiction
    (24, 59),                   -- Sapiens -> Modern & World History
    (25, 53),                   -- The Intelligent Investor -> Personal Finance

    -- Publisher 3: Simon & Schuster (Books 26–31)
    (26, 49), (26, 50),         -- Bloodlines: A Memoir -> Celebrity & Entertainment, Personal Memoirs
    (27, 51),                   -- Steve Jobs -> Tech & Business Leaders
    (28, 35), (28, 9),          -- The Catcher in the Rye -> Modern Classics, Literary Fiction
    (29, 8),                    -- Pet Sematary -> Horror
    (30, 55),                   -- Salt, Fat, Acid, Heat -> Cooking Fundamentals
    (31, 22),                   -- Prisoners of Geography -> Politics & Current Affairs

    -- Publisher 4: Hachette Book Group (Books 32–33)
    (32, 37),                   -- The Whole Truth -> Espionage
    (33, 37),                   -- Deliver Us from Evil -> Espionage

    -- Publisher 5: Macmillan Publishers (Books 34–36)
    (34, 38),                   -- The Silent Patient -> Psychological Thrillers
    (35, 43),                   -- The Nightingale -> World War I & II
    (36, 24),                   -- Thinking, Fast and Slow -> Psychology

    -- Publisher 6: Sourcebooks (Books 37–39)
    (37, 38),                   -- Never Lie -> Psychological Thrillers
    (38, 69),                   -- If He Had Been with Me -> Children's / YA / Romance
    (39, 69),                   -- If Only I Had Told Her -> Children's / YA / Romance

    -- Publisher 7: Kensington Publishing (Books 40–41)
    (40, 7),                    -- The Orphan Collector -> Historical Fiction
    (41, 7), (41, 5),           -- The Lost Girls of Willowbrook -> Historical Fiction, Crime & Thrillers

    -- Publisher 8: Bloomsbury Publishing (Books 42–45)
    (42, 66), (42, 68),         -- Harry Potter 1 -> Fantasy & Magic, YA Fantasy
    (43, 66), (43, 68),         -- Harry Potter 2 -> Fantasy & Magic, YA Fantasy
    (44, 66), (44, 68),         -- Harry Potter 3 -> Fantasy & Magic, YA Fantasy
    (45, 66), (45, 68),         -- Harry Potter 4 -> Fantasy & Magic, YA Fantasy

    -- Publisher 9: Chronicle Books (Books 46–47)
    (46, 19),                   -- The Worst-Case Scenario Survival Handbook -> Humour
    (47, 19),                   -- I Could Pee on This -> Humour

    -- Publisher 10: Pearson Education (Books 48–49)
    (48, 62),                   -- The C Programming Language -> Computing & Programming
    (49, 62),                   -- Effective Java -> Computing & Programming

    -- Publisher 11: Hardie Grant Books (Books 50–51)
    (50, 56),                   -- The Seasonal Herbalist -> Holistic & Herbal Health
    (51, 57);                   -- Simplify Your Life -> Personal Development


--------------------------------------------------------------------------------------------------------------
-- Matching new books to their categories --
--------------------------------------------------------------------------------------------------------------
INSERT INTO books_categories (book_id, category_id)
VALUES
    -- Publisher 1: Penguin Random House (Books 52–54)
    (52, 44),                   -- People We Meet on Vacation -> Contemporary Romance
    (53, 60), (53, 33),         -- Meditations -> Ancient Philosophy, Ancient & Classical
    (54, 59),                   -- The Silk Roads: A New History of the World -> Modern & World History

    -- Publisher 2: HarperCollins (Books 55–59)
    (55, 44),                   -- Blind Date with a Book -> Contemporary Romance
    (56, 44),                   -- Read Between the Lines -> Contemporary Romance
    (57, 44),                   -- Meet Me Under the Northern Lights -> Contemporary Romance
    (58, 57), (58, 24),         -- The Subtle Art of Not Giving a F*ck -> Personal Development, Psychology
    (59, 60), (59, 33),         -- The Art of War -> Ancient Philosophy, Ancient & Classical

    -- Publisher 3: Simon & Schuster (Books 60–64)
    (60, 8),                    -- Carrie -> Horror
    (61, 8),                    -- The Shining -> Horror
    (62, 8),                    -- It -> Horror
    (63, 57),                   -- The 7 Habits of Highly Effective People -> Personal Development
    (64, 59),                   -- 1776 -> Modern & World History

    -- Publisher 4: Hachette Book Group (Books 65–68)
    (65, 22),                   -- The Power of Geography -> Politics & Current Affairs
    (66, 24),                   -- Predictably Irrational -> Psychology
    (67, 59),                   -- The Guns of August -> Modern & World History
    (68, 5), (68, 38),          -- The Guest List -> Crime & Thrillers, Psychological Thrillers

    -- Publisher 5: Macmillan Publishers (Books 69–72)
    (69, 7),                    -- The Four Winds -> Historical Fiction
    (70, 24), (70, 53),         -- Nudge -> Psychology, Personal Finance
    (71, 60), (71, 9),          -- Sophie's World -> Ancient Philosophy, Literary Fiction
    (72, 24),                   -- The Body Keeps the Score -> Psychology

    -- Publisher 6: Sourcebooks (Books 73–75)
    (73, 38),                   -- The Housemaid -> Psychological Thrillers
    (74, 7), (74, 43),          -- The Diamond Eye -> Historical Fiction, World War I & II
    (75, 66), (75, 68),         -- A Deadly Education -> Fantasy & Magic, YA Fantasy

    -- Publisher 7: Kensington Publishing (Books 76–78)
    (76, 7),                    -- What She Left Behind -> Historical Fiction
    (77, 7), (77, 43),          -- The Alice Network -> Historical Fiction, World War I & II
    (78, 8), (78, 7),           -- Mexican Gothic -> Horror, Historical Fiction

    -- Publisher 8: Bloomsbury Publishing (Books 79–81)
    (79, 66), (79, 68),         -- Harry Potter and the Order of the Phoenix -> Fantasy & Magic, YA Fantasy
    (80, 66), (80, 68),         -- Harry Potter and the Half-Blood Prince -> Fantasy & Magic, YA Fantasy
    (81, 66), (81, 68),         -- Harry Potter and the Deathly Hallows -> Fantasy & Magic, YA Fantasy

    -- Publisher 9: Chronicle Books (Books 82–84)
    (82, 13),                   -- The Art of Pixar -> Art, Design & Architecture
    (83, 13), (83, 57),         -- Steal Like an Artist -> Art, Design & Architecture, Personal Development
    (84, 55),                   -- Flour Water Salt Yeast -> Cooking Fundamentals

    -- Publisher 10: Pearson Education (Books 85–87)
    (85, 62),                   -- Clean Code -> Computing & Programming
    (86, 62),                   -- Design Patterns: Elements of Reusable Object-Oriented Software -> Computing & Programming
    (87, 62),                   -- The Pragmatic Programmer -> Computing & Programming

    -- Publisher 11: Hardie Grant Books (Books 88–90)
    (88, 55),                   -- Plenty -> Cooking Fundamentals
    (89, 55),                   -- Ottolenghi Simple -> Cooking Fundamentals
    (90, 20);                   -- Entangled Life -> Nature & Environment

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO discounts (percentage, active_from, active_to)
VALUES
    (20, '2026-10-02', '2026-10-11'), -- 1; October Study & Kickoff Sale
    (15, '2026-10-16', '2026-10-31'), -- 2; October Spooky Season Sale
    (10, '2026-11-01', '2026-11-15'), -- 3; Cozy Autumn Sale
    (40, '2026-11-27', '2026-11-28'), -- 4; Black Friday Flash Sale
    (30, '2026-12-16', '2026-12-23'); -- 5; Pre-Holiday Clearance


INSERT INTO books_discounts (discount_id, book_id)
VALUES
    --------------------------------------------------------------------------------------------------
    -- Discount 1: October Study & Kickoff Sale (20% off | Oct 2–11) -> 10 academic/study titles
    --------------------------------------------------------------------------------------------------
    (1, 5),   -- The Republic (Philosophy): $85.00 -> $68.00 (wholesale $55.00 | +$13.00)
    (1, 16),  -- Women in Science (STEM): $54.00 -> $43.20 (wholesale $35.00 | +$8.20)
    (1, 17),  -- A Brief History of Time (Physics): $46.00 -> $36.80 (wholesale $30.00 | +$6.80)
    (1, 24),  -- Sapiens (World History): $78.00 -> $62.40 (wholesale $52.00 | +$10.40)
    (1, 36),  -- Thinking, Fast and Slow (Psychology): $49.00 -> $39.20 (wholesale $31.00 | +$8.20)
    (1, 48),  -- The C Programming Language (Computing): $105.00 -> $84.00 (wholesale $65.00 | +$19.00)
    (1, 49),  -- Effective Java (Computing): $104.99 -> $83.99 (wholesale $68.00 | +$15.99)
    (1, 53),  -- Meditations (Philosophy): $34.00 -> $27.20 (wholesale $20.00 | +$7.20)
    (1, 66),  -- Predictably Irrational (Behavioral Economics): $42.00 -> $33.60 (wholesale $25.00 | +$8.60)
    (1, 85),  -- Clean Code (Software Engineering): $112.00 -> $89.60 (wholesale $72.00 | +$17.60)

    --------------------------------------------------------------------------------------------------
    -- Discount 2: October Spooky Season Sale (15% off | Oct 16–31) -> 11 horror/thriller/gothic titles
    --------------------------------------------------------------------------------------------------
    (2, 9),   -- 1984 (Dark Dystopian): $34.00 -> $28.90 (wholesale $20.00 | +$8.90)
    (2, 11),  -- The Night Circus (Dark Atmospheric Fantasy): $40.00 -> $34.00 (wholesale $25.00 | +$9.00)
    (2, 29),  -- Pet Sematary (Horror): $42.00 -> $35.70 (wholesale $28.00 | +$7.70)
    (2, 34),  -- The Silent Patient (Psychological Thriller): $38.00 -> $32.30 (wholesale $20.00 | +$12.30)
    (2, 37),  -- Never Lie (Psychological Thriller): $35.50 -> $30.18 (wholesale $20.00 | +$10.18)
    (2, 44),  -- Harry Potter and the Prisoner of Azkaban (Dementors/Werewolves): $36.00 -> $30.60 (wholesale $21.00 | +$9.60)
    (2, 60),  -- Carrie (Horror): $42.00 -> $35.70 (wholesale $28.00 | +$7.70)
    (2, 61),  -- The Shining (Horror): $52.00 -> $44.20 (wholesale $38.00 | +$6.20)
    (2, 62),  -- It (Horror): $68.00 -> $57.80 (wholesale $48.00 | +$9.80)
    (2, 73),  -- The Housemaid (Psychological Thriller): $36.99 -> $31.44 (wholesale $21.50 | +$9.94)
    (2, 78),  -- Mexican Gothic (Gothic Horror): $39.50 -> $33.58 (wholesale $23.50 | +$10.08)

    --------------------------------------------------------------------------------------------------
    -- Discount 3: Cozy Autumn Sale (10% off | Nov 1–15) -> 10 warm romance/baking/nature/classic titles
    --------------------------------------------------------------------------------------------------
    (3, 7),   -- Pride and Prejudice (Cozy Classic): $32.00 -> $28.80 (wholesale $19.00 | +$9.80)
    (3, 12),  -- Beach Read (Contemporary Romance): $38.00 -> $34.20 (wholesale $23.00 | +$11.20)
    (3, 19),  -- Braiding Sweetgrass (Harvest & Nature): $44.00 -> $39.60 (wholesale $27.00 | +$12.60)
    (3, 22),  -- The Hobbit (Cozy Adventure Fantasy): $38.00 -> $34.20 (wholesale $20.00 | +$14.20)
    (3, 23),  -- To Kill a Mockingbird (Autumn Classic): $115.00 -> $103.50 (wholesale $76.00 | +$27.50)
    (3, 30),  -- Salt, Fat, Acid, Heat (Comfort Cooking): $98.00 -> $88.20 (wholesale $65.00 | +$23.20)
    (3, 52),  -- People We Meet on Vacation (Contemporary Romance): $40.00 -> $36.00 (wholesale $25.00 | +$11.00)
    (3, 56),  -- Read Between the Lines (Bookish Romance): $38.00 -> $34.20 (wholesale $24.00 | +$10.20)
    (3, 69),  -- The Four Winds (Sweeping Historical Fiction): $58.00 -> $52.20 (wholesale $36.00 | +$16.20)
    (3, 84),  -- Flour Water Salt Yeast (Artisan Bread Baking): $82.00 -> $73.80 (wholesale $52.00 | +$21.80)

    --------------------------------------------------------------------------------------------------
    -- Discount 4: Black Friday Flash Sale (40% off | Nov 27–28) -> 8 flagship doorbuster titles
    --------------------------------------------------------------------------------------------------
    (4, 1),   -- The Fellowship of the Ring (Series #1 Flagship): $45.00 -> $27.00 (wholesale $22.00 | +$5.00)
    (4, 8),   -- Project Hail Mary [post-hike] (Sci-Fi Blockbuster): $50.00 -> $30.00 (wholesale $32.00 | -$2.00)
    (4, 18),  -- The Lean Startup (Business Bestseller): $68.00 -> $40.80 (wholesale $45.00 | -$4.20)
    (4, 25),  -- The Intelligent Investor (Finance Flagship): $62.00 -> $37.20 (wholesale $40.00 | -$2.80)
    (4, 27),  -- Steve Jobs (Flagship Biography): $75.00 -> $45.00 (wholesale $51.00 | -$6.00)
    (4, 42),  -- Harry Potter 1 [post-hike] (Series #1 Flagship): $39.99 -> $23.99 (wholesale $23.99 | $0.00)
    (4, 81),  -- Harry Potter and the Deathly Hallows (Series Finale): $46.00 -> $27.60 (wholesale $28.50 | -$0.90)
    (4, 82),  -- The Art of Pixar (Collector's Hardcover): $95.00 -> $57.00 (wholesale $62.00 | -$5.00)

    --------------------------------------------------------------------------------------------------
    -- Discount 5: Pre-Holiday Clearance (30% off | Dec 16–23) -> 11 winter/giftable titles
    --------------------------------------------------------------------------------------------------
    (5, 2),   -- The Two Towers (LOTR Gift Completion): $50.00 -> $35.00 (wholesale $30.00 | +$5.00)
    (5, 3),   -- The Return of the King (LOTR Gift Completion): $55.00 -> $38.50 (wholesale $33.00 | +$5.50)
    (5, 15),  -- The Very Hungry Caterpillar [post-hike] (Kids' Gift): $32.00 -> $22.40 (wholesale $19.00 | +$3.40)
    (5, 21),  -- The Owl Who Was Afraid of the Dark (Kids' Bedtime Gift): $35.00 -> $24.50 (wholesale $25.00 | -$0.50)
    (5, 43),  -- Harry Potter and the Chamber of Secrets (Series Gift): $34.99 -> $24.49 (wholesale $20.99 | +$3.50)
    (5, 46),  -- The Worst-Case Scenario Survival Handbook (Stocking Stuffer): $38.95 -> $27.27 (wholesale $21.50 | +$5.77)
    (5, 47),  -- I Could Pee on This (Humour Stocking Stuffer): $32.95 -> $23.07 (wholesale $20.50 | +$2.57)
    (5, 50),  -- The Seasonal Herbalist (Dec 1 Winter Wellness Release): $110.00 -> $77.00 (wholesale $75.00 | +$2.00)
    (5, 57),  -- Meet Me Under the Northern Lights (Winter Holiday Romance): $38.00 -> $26.60 (wholesale $24.00 | +$2.60)
    (5, 83),  -- Steal Like an Artist (Creative Gift Book): $33.00 -> $23.10 (wholesale $19.50 | +$3.60)
    (5, 89);  -- Ottolenghi Simple (Holiday Hosting Cookbook): $88.00 -> $61.60 (wholesale $56.00 | +$5.60)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO sales (sale_date)
VALUES
    -- Pre-Campaign Regular Day (Oct 1) -> 2 sales
    ('2026-10-01T11:15:00'), -- 1   (Thu AM - Regular day)
    ('2026-10-01T16:40:00'), -- 2   (Thu PM - Regular day)

    -- Discount 1: October Study & Kickoff Sale (20% off | Oct 2–11; Closed Mon Oct 5) -> 31 sales
    ('2026-10-02T10:20:00'), -- 3   (Fri AM - Discount 1)
    ('2026-10-02T14:15:00'), -- 4   (Fri PM - Discount 1)
    ('2026-10-02T18:05:00'), -- 5   (Fri Eve - Discount 1)
    ('2026-10-03T10:10:00'), -- 6   (Sat AM - Discount 1)
    ('2026-10-03T13:25:00'), -- 7   (Sat Midday - Discount 1)
    ('2026-10-03T16:10:00'), -- 8   (Sat PM - Discount 1)
    ('2026-10-03T18:50:00'), -- 9   (Sat Eve - Discount 1)
    ('2026-10-04T10:45:00'), -- 10  (Sun AM - Discount 1)
    ('2026-10-04T13:30:00'), -- 11  (Sun Midday - Discount 1)
    ('2026-10-04T16:15:00'), -- 12  (Sun PM - Discount 1)
    ('2026-10-04T18:40:00'), -- 13  (Sun Eve - Discount 1)
    ('2026-10-06T11:05:00'), -- 14  (Tue AM - Discount 1)
    ('2026-10-06T14:50:00'), -- 15  (Tue PM - Discount 1)
    ('2026-10-06T18:15:00'), -- 16  (Tue Eve - Discount 1)
    ('2026-10-07T10:55:00'), -- 17  (Wed AM - Discount 1)
    ('2026-10-07T14:35:00'), -- 18  (Wed PM - Discount 1)
    ('2026-10-07T17:55:00'), -- 19  (Wed Eve - Discount 1)
    ('2026-10-08T11:20:00'), -- 20  (Thu AM - Discount 1)
    ('2026-10-08T15:00:00'), -- 21  (Thu PM - Discount 1)
    ('2026-10-08T18:20:00'), -- 22  (Thu Eve - Discount 1)
    ('2026-10-09T10:30:00'), -- 23  (Fri AM - Discount 1)
    ('2026-10-09T14:40:00'), -- 24  (Fri PM - Discount 1)
    ('2026-10-09T18:10:00'), -- 25  (Fri Eve - Discount 1)
    ('2026-10-10T10:15:00'), -- 26  (Sat AM - Discount 1)
    ('2026-10-10T13:10:00'), -- 27  (Sat Midday - Discount 1)
    ('2026-10-10T16:05:00'), -- 28  (Sat PM - Discount 1)
    ('2026-10-10T18:45:00'), -- 29  (Sat Eve - Discount 1)
    ('2026-10-11T10:40:00'), -- 30  (Sun AM - Discount 1)
    ('2026-10-11T13:35:00'), -- 31  (Sun Midday - Discount 1)
    ('2026-10-11T16:20:00'), -- 32  (Sun PM - Discount 1)
    ('2026-10-11T18:55:00'), -- 33  (Sun Eve - Discount 1 final day)

    -- Mid-October Regular Days (Oct 13–15; Closed Mon Oct 12) -> 6 sales
    ('2026-10-13T11:30:00'), -- 34  (Tue AM - Regular day)
    ('2026-10-13T16:45:00'), -- 35  (Tue PM - Regular day)
    ('2026-10-14T12:10:00'), -- 36  (Wed AM - Regular day)
    ('2026-10-14T17:15:00'), -- 37  (Wed PM - Regular day)
    ('2026-10-15T11:45:00'), -- 38  (Thu AM - Regular day)
    ('2026-10-15T16:50:00'), -- 39  (Thu PM - Regular day)

    -- Discount 2: October Spooky Season Sale (15% off | Oct 16–31; Closed Mon Oct 19, 26) -> 47 sales
    ('2026-10-16T10:35:00'), -- 40  (Fri AM - Discount 2)
    ('2026-10-16T14:25:00'), -- 41  (Fri PM - Discount 2)
    ('2026-10-16T18:00:00'), -- 42  (Fri Eve - Discount 2)
    ('2026-10-17T10:15:00'), -- 43  (Sat AM - Discount 2)
    ('2026-10-17T13:05:00'), -- 44  (Sat Midday - Discount 2)
    ('2026-10-17T15:50:00'), -- 45  (Sat PM - Discount 2)
    ('2026-10-17T18:35:00'), -- 46  (Sat Eve - Discount 2)
    ('2026-10-18T10:50:00'), -- 47  (Sun AM - Discount 2)
    ('2026-10-18T13:40:00'), -- 48  (Sun Midday - Discount 2)
    ('2026-10-18T16:15:00'), -- 49  (Sun PM - Discount 2)
    ('2026-10-18T18:50:00'), -- 50  (Sun Eve - Discount 2)
    ('2026-10-20T11:10:00'), -- 51  (Tue AM - Discount 2)
    ('2026-10-20T14:55:00'), -- 52  (Tue PM - Discount 2)
    ('2026-10-20T18:10:00'), -- 53  (Tue Eve - Discount 2)
    ('2026-10-21T10:45:00'), -- 54  (Wed AM - Discount 2)
    ('2026-10-21T14:30:00'), -- 55  (Wed PM - Discount 2)
    ('2026-10-21T17:50:00'), -- 56  (Wed Eve - Discount 2)
    ('2026-10-22T11:15:00'), -- 57  (Thu AM - Discount 2)
    ('2026-10-22T15:05:00'), -- 58  (Thu PM - Discount 2)
    ('2026-10-22T18:25:00'), -- 59  (Thu Eve - Discount 2)
    ('2026-10-23T10:40:00'), -- 60  (Fri AM - Discount 2)
    ('2026-10-23T14:45:00'), -- 61  (Fri PM - Discount 2)
    ('2026-10-23T18:15:00'), -- 62  (Fri Eve - Discount 2)
    ('2026-10-24T10:20:00'), -- 63  (Sat AM - Discount 2)
    ('2026-10-24T13:15:00'), -- 64  (Sat Midday - Discount 2)
    ('2026-10-24T16:00:00'), -- 65  (Sat PM - Discount 2)
    ('2026-10-24T18:45:00'), -- 66  (Sat Eve - Discount 2)
    ('2026-10-25T10:55:00'), -- 67  (Sun AM - Discount 2)
    ('2026-10-25T13:45:00'), -- 68  (Sun Midday - Discount 2)
    ('2026-10-25T16:25:00'), -- 69  (Sun PM - Discount 2)
    ('2026-10-25T18:55:00'), -- 70  (Sun Eve - Discount 2)
    ('2026-10-27T11:00:00'), -- 71  (Tue AM - Discount 2)
    ('2026-10-27T14:40:00'), -- 72  (Tue PM - Discount 2)
    ('2026-10-27T18:05:00'), -- 73  (Tue Eve - Discount 2)
    ('2026-10-28T10:50:00'), -- 74  (Wed AM - Discount 2)
    ('2026-10-28T14:35:00'), -- 75  (Wed PM - Discount 2)
    ('2026-10-28T18:00:00'), -- 76  (Wed Eve - Discount 2)
    ('2026-10-29T11:25:00'), -- 77  (Thu AM - Discount 2)
    ('2026-10-29T15:10:00'), -- 78  (Thu PM - Discount 2)
    ('2026-10-29T18:30:00'), -- 79  (Thu Eve - Discount 2)
    ('2026-10-30T10:30:00'), -- 80  (Fri AM - Discount 2)
    ('2026-10-30T14:20:00'), -- 81  (Fri PM - Discount 2)
    ('2026-10-30T18:10:00'), -- 82  (Fri Eve - Discount 2)
    ('2026-10-31T10:15:00'), -- 83  (Sat AM - Discount 2 Halloween)
    ('2026-10-31T13:10:00'), -- 84  (Sat Midday - Discount 2 Halloween)
    ('2026-10-31T16:05:00'), -- 85  (Sat PM - Discount 2 Halloween)
    ('2026-10-31T18:50:00'), -- 86  (Sat Eve - Discount 2 Halloween finale)

    -- Discount 3: Cozy Autumn Sale (10% off | Nov 1–15; Closed Mon Nov 2, 9) -> 44 sales
    ('2026-11-01T10:40:00'), -- 87  (Sun AM - Discount 3)
    ('2026-11-01T13:30:00'), -- 88  (Sun Midday - Discount 3)
    ('2026-11-01T16:15:00'), -- 89  (Sun PM - Discount 3)
    ('2026-11-01T18:45:00'), -- 90  (Sun Eve - Discount 3)
    ('2026-11-03T11:05:00'), -- 91  (Tue AM - Discount 3)
    ('2026-11-03T14:50:00'), -- 92  (Tue PM - Discount 3)
    ('2026-11-03T18:10:00'), -- 93  (Tue Eve - Discount 3)
    ('2026-11-04T10:55:00'), -- 94  (Wed AM - Discount 3)
    ('2026-11-04T14:40:00'), -- 95  (Wed PM - Discount 3)
    ('2026-11-04T17:55:00'), -- 96  (Wed Eve - Discount 3)
    ('2026-11-05T11:15:00'), -- 97  (Thu AM - Discount 3)
    ('2026-11-05T15:00:00'), -- 98  (Thu PM - Discount 3)
    ('2026-11-05T18:20:00'), -- 99  (Thu Eve - Discount 3)
    ('2026-11-06T10:35:00'), -- 100 (Fri AM - Discount 3)
    ('2026-11-06T14:30:00'), -- 101 (Fri PM - Discount 3)
    ('2026-11-06T18:05:00'), -- 102 (Fri Eve - Discount 3)
    ('2026-11-07T10:15:00'), -- 103 (Sat AM - Discount 3)
    ('2026-11-07T13:05:00'), -- 104 (Sat Midday - Discount 3)
    ('2026-11-07T15:55:00'), -- 105 (Sat PM - Discount 3)
    ('2026-11-07T18:40:00'), -- 106 (Sat Eve - Discount 3)
    ('2026-11-08T10:50:00'), -- 107 (Sun AM - Discount 3)
    ('2026-11-08T13:35:00'), -- 108 (Sun Midday - Discount 3)
    ('2026-11-08T16:10:00'), -- 109 (Sun PM - Discount 3)
    ('2026-11-08T18:50:00'), -- 110 (Sun Eve - Discount 3)
    ('2026-11-10T11:10:00'), -- 111 (Tue AM - Discount 3)
    ('2026-11-10T14:45:00'), -- 112 (Tue PM - Discount 3)
    ('2026-11-10T18:15:00'), -- 113 (Tue Eve - Discount 3)
    ('2026-11-11T10:45:00'), -- 114 (Wed AM - Discount 3)
    ('2026-11-11T14:35:00'), -- 115 (Wed PM - Discount 3)
    ('2026-11-11T18:00:00'), -- 116 (Wed Eve - Discount 3)
    ('2026-11-12T11:20:00'), -- 117 (Thu AM - Discount 3)
    ('2026-11-12T15:05:00'), -- 118 (Thu PM - Discount 3)
    ('2026-11-12T18:25:00'), -- 119 (Thu Eve - Discount 3)
    ('2026-11-13T10:30:00'), -- 120 (Fri AM - Discount 3)
    ('2026-11-13T14:25:00'), -- 121 (Fri PM - Discount 3)
    ('2026-11-13T18:10:00'), -- 122 (Fri Eve - Discount 3)
    ('2026-11-14T10:20:00'), -- 123 (Sat AM - Discount 3)
    ('2026-11-14T13:10:00'), -- 124 (Sat Midday - Discount 3)
    ('2026-11-14T16:00:00'), -- 125 (Sat PM - Discount 3)
    ('2026-11-14T18:45:00'), -- 126 (Sat Eve - Discount 3)
    ('2026-11-15T10:45:00'), -- 127 (Sun AM - Discount 3)
    ('2026-11-15T13:40:00'), -- 128 (Sun Midday - Discount 3)
    ('2026-11-15T16:20:00'), -- 129 (Sun PM - Discount 3)
    ('2026-11-15T18:55:00'), -- 130 (Sun Eve - Discount 3 final day)

    -- Late-November Regular Days (Nov 17–22; Closed Mon Nov 16) -> 14 sales
    ('2026-11-17T11:30:00'), -- 131 (Tue AM - Regular day)
    ('2026-11-17T16:40:00'), -- 132 (Tue PM - Regular day)
    ('2026-11-18T12:05:00'), -- 133 (Wed AM - Regular day)
    ('2026-11-18T17:10:00'), -- 134 (Wed PM - Regular day)
    ('2026-11-19T11:40:00'), -- 135 (Thu AM - Regular day)
    ('2026-11-19T16:55:00'), -- 136 (Thu PM - Regular day)
    ('2026-11-20T12:15:00'), -- 137 (Fri AM - Regular day)
    ('2026-11-20T17:20:00'), -- 138 (Fri PM - Regular day)
    ('2026-11-21T11:00:00'), -- 139 (Sat AM - Regular day)
    ('2026-11-21T14:45:00'), -- 140 (Sat PM - Regular day)
    ('2026-11-21T18:10:00'), -- 141 (Sat Eve - Regular day)
    ('2026-11-22T11:15:00'), -- 142 (Sun AM - Regular day)
    ('2026-11-22T15:00:00'), -- 143 (Sun PM - Regular day)
    ('2026-11-22T18:20:00'); -- 144 (Sun Eve - Regular day)


INSERT INTO books_sales (sale_id, book_id, quantity, price_charged_per_book, discount_id)
VALUES
    -- ================================================================================================
    -- PRE-CAMPAIGN REGULAR DAY (Oct 1 | Sales 1–2)
    -- ================================================================================================
    (1, 1, 2, 45.00, NULL),      -- LOTR Series Bundle
    (1, 2, 1, 50.00, NULL),
    (1, 3, 1, 55.00, NULL),
 
    (2, 42, 2, 34.99, NULL),     -- Harry Potter 1 & 2 (Old retail $34.99)
    (2, 43, 1, 34.99, NULL),
 
    -- ================================================================================================
    -- DISCOUNT 1: OCTOBER STUDY & KICKOFF SALE (20% off | Oct 2–11 | Sales 3–33)
    -- Discounted IDs: 5, 16, 17, 24, 36, 48, 49, 53, 66, 85
    -- ================================================================================================
    (3, 48, 2, 84.00, 1),        -- CS Study Pair: C Programming (105 - 20%) + Effective Java (104.99 - 20%)
    (3, 49, 2, 83.99, 1),
 
    (4, 36, 2, 39.20, 1),        -- Behavioral Econ Study Trio: Thinking Fast & Slow + Predictably Irrational + Nudge
    (4, 66, 2, 33.60, 1),
    (4, 70, 1, 43.00, NULL),
 
    (5, 24, 2, 62.40, 1),        -- World History Study Pair: Sapiens (78 - 20%) + The Silk Roads
    (5, 54, 1, 48.00, NULL),
 
    (6, 85, 2, 89.60, 1),        -- Software Craft Pair: Clean Code (112 - 20%) + The Pragmatic Programmer
    (6, 87, 1, 118.00, NULL),
 
    (7, 5, 2, 68.00, 1),         -- Ancient Philosophy Pair: The Republic (85 - 20%) + Meditations (34 - 20%)
    (7, 53, 2, 27.20, 1),
 
    (8, 16, 2, 43.20, 1),        -- STEM Study Pair: Women in Science (54 - 20%) + Brief History of Time (46 - 20%)
    (8, 17, 2, 36.80, 1),
 
    (9, 42, 2, 34.99, NULL),     -- Weekend Harry Potter Pair (Old retail $34.99)
    (9, 43, 2, 34.99, NULL),
 
    (10, 48, 1, 84.00, 1),       -- Computer Science Trio (All 20% off)
    (10, 49, 1, 83.99, 1),
    (10, 85, 1, 89.60, 1),
 
    (11, 36, 2, 39.20, 1),       -- Psychology Study Bundle
    (11, 66, 1, 33.60, 1),
    (11, 72, 1, 47.00, NULL),
 
    (12, 24, 2, 62.40, 1),       -- History Study Bundle
    (12, 64, 1, 45.00, NULL),
    (12, 67, 1, 46.00, NULL),
 
    (13, 8, 2, 45.00, NULL),     -- Sci-Fi Pair (Old retail $45.00)
    (13, 10, 1, 36.00, NULL),
 
    (14, 5, 1, 68.00, 1),        -- Philosophy & Strategy Bundle
    (14, 53, 2, 27.20, 1),
    (14, 59, 1, 32.00, NULL),
 
    (15, 17, 2, 36.80, 1),       -- Science Study Pair (20% off)
    (15, 16, 1, 43.20, 1),
 
    (16, 48, 2, 84.00, 1),       -- Programming Pair (20% off)
    (16, 85, 1, 89.60, 1),
 
    (17, 36, 2, 39.20, 1),       -- Behavioral Econ Pair (20% off)
    (17, 66, 2, 33.60, 1),
 
    (18, 49, 2, 83.99, 1),       -- Java + Pragmatic Programmer
    (18, 87, 1, 118.00, NULL),
 
    (19, 12, 1, 38.00, NULL),    -- Vacation Romance Pair (Full price during Discount 1)
    (19, 52, 1, 40.00, NULL),
 
    (20, 24, 2, 62.40, 1),       -- World History Pair
    (20, 54, 1, 48.00, NULL),
 
    (21, 5, 2, 68.00, 1),        -- Philosophy Trio
    (21, 53, 1, 27.20, 1),
    (21, 71, 1, 45.00, NULL),
 
    (22, 63, 2, 46.00, NULL),    -- Productivity & Startup Pair
    (22, 18, 1, 68.00, NULL),
 
    (23, 16, 2, 43.20, 1),       -- STEM Study Pair (20% off)
    (23, 17, 2, 36.80, 1),
 
    (24, 48, 1, 84.00, 1),       -- Computer Science Trio (All 20% off)
    (24, 49, 1, 83.99, 1),
    (24, 85, 1, 89.60, 1),
 
    (25, 34, 2, 38.00, NULL),    -- Thriller Pair (Full price during Discount 1)
    (25, 73, 1, 36.99, NULL),
 
    (26, 36, 2, 39.20, 1),       -- Behavioral Econ Trio
    (26, 66, 2, 33.60, 1),
    (26, 70, 1, 43.00, NULL),
 
    (27, 24, 2, 62.40, 1),       -- History & Geopolitics
    (27, 65, 1, 44.00, NULL),
 
    (28, 85, 2, 89.60, 1),       -- Software Engineering Pair
    (28, 87, 1, 118.00, NULL),
 
    (29, 1, 1, 45.00, NULL),     -- Weekend LOTR Trilogy
    (29, 2, 1, 50.00, NULL),
    (29, 3, 1, 55.00, NULL),
 
    (30, 5, 1, 68.00, 1),        -- Ancient Philosophy Pair (20% off)
    (30, 53, 2, 27.20, 1),
 
    (31, 48, 2, 84.00, 1),       -- CS Final-Day Stock-Up (20% off)
    (31, 49, 2, 83.99, 1),
 
    (32, 16, 2, 43.20, 1),       -- Academic Trio (All 20% off)
    (32, 17, 1, 36.80, 1),
    (32, 24, 1, 62.40, 1),
 
    (33, 36, 1, 39.20, 1),       -- Discount 1 Finale Pair (20% off)
    (33, 66, 1, 33.60, 1),
 
    -- ================================================================================================
    -- MID-OCTOBER REGULAR DAYS (Oct 13–15 | Sales 34–39)
    -- ================================================================================================
    (34, 15, 3, 29.00, NULL),    -- Children's Pair (Old retail $29.00)
    (34, 21, 1, 35.00, NULL),
 
    (35, 38, 2, 40.99, NULL),    -- YA Romance Duology
    (35, 39, 1, 52.99, NULL),
 
    (36, 18, 1, 68.00, NULL),    -- Business & Investing Pair
    (36, 25, 1, 62.00, NULL),
 
    (37, 8, 2, 45.00, NULL),     -- Sci-Fi / Dystopian Pair (Old retail $45.00)
    (37, 14, 1, 35.00, NULL),
 
    (38, 32, 1, 40.00, NULL),    -- Shaw Espionage Duology
    (38, 33, 1, 42.00, NULL),
 
    (39, 82, 1, 95.00, NULL),    -- Art & Creativity Pair
    (39, 83, 1, 33.00, NULL),
 
    -- ================================================================================================
    -- DISCOUNT 2: OCTOBER SPOOKY SEASON SALE (15% off | Oct 16–31 | Sales 40–86)
    -- Discounted IDs: 9, 11, 29, 34, 37, 44, 60, 61, 62, 73, 78
    -- ================================================================================================
    (40, 34, 3, 32.30, 2),       -- Psychological Thriller Duo: The Silent Patient + The Housemaid (15% off)
    (40, 73, 2, 31.44, 2),
 
    (41, 60, 2, 35.70, 2),       -- Stephen King Horror Trio: Carrie + The Shining + It (15% off)
    (41, 61, 2, 44.20, 2),
    (41, 62, 1, 57.80, 2),
 
    (42, 11, 2, 34.00, 2),       -- Dark Atmospheric & Gothic Duo: The Night Circus + Mexican Gothic (15% off)
    (42, 78, 2, 33.58, 2),
 
    (43, 42, 2, 34.99, NULL),    -- Harry Potter 1–3 Bundle (Book 44 at 15% off; Book 42 old retail $34.99)
    (43, 43, 1, 34.99, NULL),
    (43, 44, 2, 30.60, 2),
 
    (44, 29, 2, 35.70, 2),       -- Stephen King Trio (15% off)
    (44, 60, 1, 35.70, 2),
    (44, 62, 1, 57.80, 2),
 
    (45, 34, 2, 32.30, 2),       -- Psychological Thriller Duo: Silent Patient + Never Lie (15% off)
    (45, 37, 2, 30.18, 2),
 
    (46, 9, 2, 28.90, 2),        -- Dark Dystopian & Fantasy (15% off)
    (46, 11, 1, 34.00, 2),
 
    (47, 73, 2, 31.44, 2),       -- Freida McFadden Thriller Duo (15% off)
    (47, 37, 2, 30.18, 2),
 
    (48, 61, 2, 44.20, 2),       -- Haunted House & Gothic Duo (15% off)
    (48, 78, 2, 33.58, 2),
 
    (49, 29, 2, 35.70, 2),       -- King Horror Pair (15% off)
    (49, 60, 2, 35.70, 2),
 
    (50, 38, 1, 40.99, NULL),    -- YA Romance Duology (Full price)
    (50, 39, 1, 52.99, NULL),
 
    (51, 34, 2, 32.30, 2),       -- Psychological Thriller Trio
    (51, 73, 2, 31.44, 2),
    (51, 68, 1, 39.00, NULL),
 
    (52, 9, 2, 28.90, 2),        -- Dystopian & Cyberpunk
    (52, 10, 1, 36.00, NULL),
 
    (53, 44, 2, 30.60, 2),       -- Dark Magic School Fantasy
    (53, 75, 1, 38.50, NULL),
 
    (54, 60, 2, 35.70, 2),       -- Stephen King Trio (15% off)
    (54, 61, 1, 44.20, 2),
    (54, 62, 1, 57.80, 2),
 
    (55, 37, 2, 30.18, 2),       -- Thriller & Dark Mystery
    (55, 41, 1, 36.95, NULL),
 
    (56, 11, 2, 34.00, 2),       -- Night Circus & Mexican Gothic (15% off)
    (56, 78, 1, 33.58, 2),
 
    (57, 34, 3, 32.30, 2),       -- Thriller Duo (15% off)
    (57, 73, 2, 31.44, 2),
 
    (58, 29, 2, 35.70, 2),       -- Pet Sematary & It (15% off)
    (58, 62, 1, 57.80, 2),
 
    (59, 42, 2, 34.99, NULL),    -- Harry Potter Bundle (Book 44 at 15% off; Book 42 old retail $34.99)
    (59, 44, 2, 30.60, 2),
    (59, 45, 1, 40.00, NULL),
 
    (60, 26, 2, 85.00, NULL),    -- Celebrity Memoir & Biography (Book 26 released Oct 22 & stocked Oct 23)
    (60, 27, 1, 75.00, NULL),
 
    (61, 60, 2, 35.70, 2),       -- King Duo (15% off)
    (61, 61, 2, 44.20, 2),
 
    (62, 34, 2, 32.30, 2),       -- Bestselling Psychological Thriller Trio (All 15% off)
    (62, 37, 2, 30.18, 2),
    (62, 73, 2, 31.44, 2),
 
    (63, 9, 2, 28.90, 2),        -- 1984 & Night Circus (15% off)
    (63, 11, 2, 34.00, 2),
 
    (64, 78, 2, 33.58, 2),       -- Gothic & Pet Sematary (15% off)
    (64, 29, 1, 35.70, 2),
 
    (65, 44, 2, 30.60, 2),       -- Harry Potter Darker Entries
    (65, 79, 1, 44.00, NULL),
    (65, 80, 1, 44.00, NULL),
 
    (66, 12, 1, 38.00, NULL),    -- Romance Pair (Full price during Discount 2)
    (66, 52, 1, 40.00, NULL),
 
    (67, 60, 1, 35.70, 2),       -- King Trio (15% off)
    (67, 61, 1, 44.20, 2),
    (67, 62, 2, 57.80, 2),
 
    (68, 34, 2, 32.30, 2),       -- Thriller Duo (15% off)
    (68, 73, 2, 31.44, 2),
 
    (69, 37, 2, 30.18, 2),       -- Never Lie & The Guest List
    (69, 68, 1, 39.00, NULL),
 
    (70, 8, 2, 45.00, NULL),     -- Sci-Fi & Kids (Old retail prices $45.00 & $29.00)
    (70, 15, 2, 29.00, NULL),
 
    (71, 29, 2, 35.70, 2),       -- Horror Duo (15% off)
    (71, 78, 2, 33.58, 2),
 
    (72, 11, 2, 34.00, 2),       -- Dark Fantasy Pair (15% off)
    (72, 44, 2, 30.60, 2),
 
    (73, 9, 2, 28.90, 2),        -- 1984 & Murakami
    (73, 13, 1, 39.00, NULL),
 
    (74, 34, 3, 32.30, 2),       -- Psychological Thriller Trio (All 15% off)
    (74, 37, 1, 30.18, 2),
    (74, 73, 2, 31.44, 2),
 
    (75, 60, 2, 35.70, 2),       -- King Duo (15% off)
    (75, 61, 1, 44.20, 2),
 
    (76, 38, 2, 40.99, NULL),    -- YA Romance Duology
    (76, 39, 1, 52.99, NULL),
 
    (77, 62, 2, 57.80, 2),       -- King Horror Pair (15% off)
    (77, 29, 1, 35.70, 2),
 
    (78, 78, 2, 33.58, 2),       -- Mexican Gothic & Night Circus (15% off)
    (78, 11, 1, 34.00, 2),
 
    (79, 32, 1, 40.00, NULL),    -- Shaw Espionage Duology
    (79, 33, 1, 42.00, NULL),
 
    (80, 34, 2, 32.30, 2),       -- Thriller Duo (15% off)
    (80, 73, 2, 31.44, 2),
 
    (81, 44, 2, 30.60, 2),       -- Magic School Fantasy
    (81, 75, 1, 38.50, NULL),
 
    (82, 9, 2, 28.90, 2),        -- Spooky Eve Pair (15% off)
    (82, 37, 2, 30.18, 2),
 
    (83, 60, 2, 35.70, 2),       -- Halloween King Trio (15% off)
    (83, 61, 2, 44.20, 2),
    (83, 62, 2, 57.80, 2),
 
    (84, 29, 2, 35.70, 2),       -- Halloween Horror Duo (15% off)
    (84, 78, 2, 33.58, 2),
 
    (85, 11, 2, 34.00, 2),       -- Halloween Fantasy Pair (15% off)
    (85, 44, 2, 30.60, 2),
 
    (86, 34, 2, 32.30, 2),       -- Halloween Thriller Finale (All 15% off)
    (86, 37, 1, 30.18, 2),
    (86, 73, 2, 31.44, 2),
 
    -- ================================================================================================
    -- DISCOUNT 3: COZY AUTUMN SALE (10% off | Nov 1–15 | Sales 87–130)
    -- Discounted IDs: 7, 12, 19, 22, 23, 30, 52, 56, 69, 84
    -- ================================================================================================
    (87, 12, 2, 34.20, 3),       -- Vacation & Cozy Romance Trio (All 10% off)
    (87, 52, 2, 36.00, 3),
    (87, 56, 1, 34.20, 3),
 
    (88, 30, 2, 88.20, 3),       -- Autumn Kitchen Bundle: Salt Fat Acid Heat + Flour Water Salt Yeast (10% off)
    (88, 84, 2, 73.80, 3),
 
    (89, 7, 2, 28.80, 3),        -- Cozy Classics & Hobbit (10% off)
    (89, 22, 2, 34.20, 3),
 
    (90, 19, 2, 39.60, 3),       -- Nature & Ecology Pair: Braiding Sweetgrass (10% off) + Entangled Life
    (90, 90, 1, 44.00, NULL),
 
    (91, 23, 2, 103.50, 3),      -- American Classics Pair: Mockingbird (10% off) + Catcher in the Rye
    (91, 28, 1, 45.00, NULL),
 
    (92, 69, 2, 52.20, 3),       -- Kristin Hannah Historical Fiction Pair: Four Winds (10% off) + Nightingale
    (92, 35, 1, 47.00, NULL),
 
    (93, 12, 2, 34.20, 3),       -- Emily Henry Vacation Pair (10% off)
    (93, 52, 2, 36.00, 3),
 
    (94, 30, 2, 88.20, 3),       -- Comfort Cooking & Baking Pair (10% off)
    (94, 84, 1, 73.80, 3),
 
    (95, 7, 2, 28.80, 3),        -- Classics Pair (10% off)
    (95, 23, 1, 103.50, 3),
 
    (96, 15, 3, 29.00, NULL),    -- Family & Cat Poetry (Full price; Book 15 old retail $29.00)
    (96, 47, 1, 32.95, NULL),
 
    (97, 56, 2, 34.20, 3),       -- Emily Kerr Romance Trio (Book 56 at 10% off)
    (97, 55, 1, 38.00, NULL),
    (97, 57, 1, 38.00, NULL),
 
    (98, 22, 2, 34.20, 3),       -- Middle-Earth Adventure Bundle (Hobbit at 10% off)
    (98, 1, 1, 45.00, NULL),
    (98, 2, 1, 50.00, NULL),
 
    (99, 19, 2, 39.60, 3),       -- Harvest & Dust Bowl Pair (10% off)
    (99, 69, 1, 52.20, 3),
 
    (100, 30, 1, 88.20, 3),      -- Autumn Baking Pair (10% off)
    (100, 84, 2, 73.80, 3),
 
    (101, 12, 2, 34.20, 3),      -- Emily Henry Duo (10% off)
    (101, 52, 2, 36.00, 3),
 
    (102, 74, 1, 41.00, NULL),   -- Kate Quinn WWII Historical Fiction Pair (Full price)
    (102, 77, 1, 42.00, NULL),
 
    (103, 7, 2, 28.80, 3),       -- Cozy Favorites (10% off)
    (103, 22, 2, 34.20, 3),
 
    (104, 23, 2, 103.50, 3),     -- Sweeping Historical & Classic Pair (10% off)
    (104, 69, 2, 52.20, 3),
 
    (105, 88, 2, 85.00, NULL),   -- Ottolenghi Cookbook Pair (Full price)
    (105, 89, 1, 88.00, NULL),
 
    (106, 42, 2, 34.99, NULL),   -- Weekend Harry Potter Bundle (Old retail $34.99)
    (106, 43, 1, 34.99, NULL),
    (106, 81, 1, 46.00, NULL),
 
    (107, 19, 2, 39.60, 3),      -- Nature & Fungi Pair
    (107, 90, 1, 44.00, NULL),
 
    (108, 12, 2, 34.20, 3),      -- Cozy Romance Trio (All 10% off)
    (108, 52, 1, 36.00, 3),
    (108, 56, 2, 34.20, 3),
 
    (109, 30, 2, 88.20, 3),      -- Cooking & Baking Pair (10% off)
    (109, 84, 2, 73.80, 3),
 
    (110, 38, 2, 40.99, NULL),   -- YA Romance Duology
    (110, 39, 1, 52.99, NULL),
 
    (111, 22, 2, 34.20, 3),      -- Hobbit (10% off) & Catcher in the Rye
    (111, 28, 1, 45.00, NULL),
 
    (112, 7, 2, 28.80, 3),       -- Classics Pair (10% off)
    (112, 23, 1, 103.50, 3),
 
    (113, 69, 2, 52.20, 3),      -- Kristin Hannah Pair
    (113, 35, 1, 47.00, NULL),
 
    (114, 12, 2, 34.20, 3),      -- Vacation Getaway Pair (10% off)
    (114, 52, 2, 36.00, 3),
 
    (115, 30, 1, 88.20, 3),      -- Autumn Kitchen Pair (10% off)
    (115, 84, 2, 73.80, 3),
 
    (116, 31, 1, 42.00, NULL),   -- Tim Marshall Geopolitics Duology
    (116, 65, 1, 44.00, NULL),
 
    (117, 19, 2, 39.60, 3),      -- Cozy Autumn Pair (10% off)
    (117, 56, 2, 34.20, 3),
 
    (118, 22, 2, 34.20, 3),      -- Hobbit (10% off) & Return of the King
    (118, 3, 1, 55.00, NULL),
 
    (119, 8, 2, 45.00, NULL),    -- Bestsellers Pair (Full price; Book 8 old retail $45.00)
    (119, 58, 1, 55.00, NULL),
 
    (120, 23, 2, 103.50, 3),     -- Mockingbird & Four Winds (10% off)
    (120, 69, 1, 52.20, 3),
 
    (121, 7, 2, 28.80, 3),       -- Pride & Prejudice + People We Meet on Vacation (10% off)
    (121, 52, 2, 36.00, 3),
 
    (122, 15, 3, 29.00, NULL),   -- Family & Survival Handbook (Full price; Book 15 old retail $29.00)
    (122, 46, 1, 38.95, NULL),
 
    (123, 30, 2, 88.20, 3),      -- Weekend Baking Bundle (10% off)
    (123, 84, 2, 73.80, 3),
 
    (124, 12, 2, 34.20, 3),      -- Contemporary Romance Trio (All 10% off)
    (124, 52, 2, 36.00, 3),
    (124, 56, 1, 34.20, 3),
 
    (125, 22, 2, 34.20, 3),      -- Hobbit & Braiding Sweetgrass (10% off)
    (125, 19, 1, 39.60, 3),
 
    (126, 79, 1, 44.00, NULL),   -- Harry Potter Books 5–7 Finale Bundle
    (126, 80, 1, 44.00, NULL),
    (126, 81, 1, 46.00, NULL),
 
    (127, 7, 2, 28.80, 3),       -- Classics Final-Day Pair (10% off)
    (127, 23, 2, 103.50, 3),
 
    (128, 69, 2, 52.20, 3),      -- Cozy Autumn Final-Day Pair (10% off)
    (128, 19, 1, 39.60, 3),
 
    (129, 30, 1, 88.20, 3),      -- Discount 3 Final-Day Trio (All 10% off)
    (129, 84, 1, 73.80, 3),
    (129, 56, 1, 34.20, 3),
 
    (130, 12, 1, 34.20, 3),      -- Discount 3 Finale Trio (All 10% off)
    (130, 52, 1, 36.00, 3),
    (130, 22, 1, 34.20, 3),
 
    -- ================================================================================================
    -- LATE-NOVEMBER REGULAR DAYS (Nov 17–22 | Sales 131–144)
    -- ================================================================================================
    (131, 18, 1, 68.00, NULL),   -- Business & Tech Leaders Trio
    (131, 25, 1, 62.00, NULL),
    (131, 27, 2, 75.00, NULL),
 
    (132, 48, 1, 105.00, NULL),  -- CS Study Pair at Full Price
    (132, 49, 1, 104.99, NULL),
 
    (133, 34, 2, 38.00, NULL),   -- Thriller Pair at Full Price
    (133, 73, 2, 36.99, NULL),
 
    (134, 38, 2, 40.99, NULL),   -- YA Romance Duology
    (134, 39, 1, 52.99, NULL),
 
    (135, 8, 2, 45.00, NULL),    -- Bestsellers Pair (Book 8 old retail $45.00)
    (135, 58, 1, 55.00, NULL),
 
    (136, 88, 2, 85.00, NULL),   -- Ottolenghi Cooking Duo
    (136, 89, 1, 88.00, NULL),
 
    (137, 15, 2, 29.00, NULL),   -- Children's Pair (Book 15 old retail $29.00)
    (137, 16, 1, 54.00, NULL),
 
    (138, 36, 1, 49.00, NULL),   -- Behavioral Econ Study Pair at Full Price
    (138, 66, 1, 42.00, NULL),
 
    (139, 31, 1, 42.00, NULL),   -- Geopolitics Duology
    (139, 65, 1, 44.00, NULL),
 
    (140, 42, 2, 34.99, NULL),   -- Harry Potter 1 & 2 (Book 42 old retail $34.99)
    (140, 43, 1, 34.99, NULL),
 
    (141, 60, 1, 42.00, NULL),   -- Stephen King Pair at Full Price
    (141, 61, 1, 52.00, NULL),
 
    -- Post-Restock 5 New Retail Prices (Sunday, Nov 22 | Sales 142–144)
    (142, 15, 2, 32.00, NULL),   -- Very Hungry Caterpillar (NEW retail $32.00; was $29.00)
    (142, 42, 2, 39.99, NULL),   -- Harry Potter 1 (NEW retail $39.99; was $34.99)
    (142, 43, 1, 34.99, NULL),
 
    (143, 8, 2, 50.00, NULL),    -- Project Hail Mary (NEW retail $50.00; was $45.00)
    (143, 25, 1, 62.00, NULL),
 
    (144, 42, 1, 39.99, NULL),   -- All 3 Price-Hiked Bestsellers Together at New Retail Prices!
    (144, 8, 1, 50.00, NULL),
    (144, 15, 1, 32.00, NULL);
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INSERT INTO restocks (restock_date)
VALUES
    ('2026-09-30T09:00:00'), -- 1 (Wed - Pre-opening initial stock purchase for 86 released titles)
    ('2026-10-09T08:30:00'), -- 2 (Fri - Discount 1 mid-sale replenishment)
    ('2026-10-23T08:30:00'), -- 3 (Fri - Book 26 new release arrival + Discount 2 thriller/kids restock)
    ('2026-10-25T08:30:00'), -- 4 (Sun - Discount 2 weekend horror/fantasy replenishment)
    ('2026-11-11T08:30:00'), -- 5 (Wed - Discount 3 autumn & bestseller replenishment)
    ('2026-11-22T08:30:00'); -- 6 (Sun - Supplier wholesale price hike restock for Books 8, 15, 42)


INSERT INTO books_restocks (restock_id, book_id, quantity, price_paid_per_book)
VALUES
    -- ================================================================================================
    -- RESTOCK 1 (2026-09-30 Wed 09:00): Pre-Opening Initial Stock (86 released books; excludes 4, 26, 50, 51)
    -- Comments show initial stock -> current copies left as of Nov 23, 2026
    -- ================================================================================================
    (1, 1, 10, 22.00),  -- Initial: 10 | Sold: 4 | Current left: 6
    (1, 2, 9, 30.00),   -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 3, 9, 33.00),   -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 5, 10, 55.00),  -- Initial: 10 | Sold: 6 | Current left: 4 (near <= 3 reorder line)
    (1, 6, 8, 23.00),   -- Initial: 8  | Sold: 0 | Current left: 8
    (1, 7, 10, 19.00),  -- Initial: 10 | Hit 2 on Nov 10 -> restocked in R5 | Current left: 8
    (1, 8, 12, 28.00),  -- Initial: 12 (old wholesale $28.00) | Hit 2 on Nov 19 -> restocked in R6 | Current left: 11
    (1, 9, 14, 20.00),  -- Initial: 14 | Sold: 10 | Current left: 4 (near <= 3 reorder line)
    (1, 10, 8, 22.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 11, 10, 25.00), -- Initial: 10 | Hit 3 on Oct 24 -> restocked in R4 | Current left: 10
    (1, 12, 12, 23.00), -- Initial: 12 | Hit 2 on Nov 8 -> restocked in R5 | Current left: 7
    (1, 13, 8, 24.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 14, 8, 21.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 15, 8, 17.00),  -- Initial: 8 (old wholesale $17.00) | Hit 3 on Oct 13 (R3) & 2 on Nov 20 (R6) | Current left: 11
    (1, 16, 12, 35.00), -- Initial: 12 | Sold: 8 | Current left: 4 (near <= 3 reorder line)
    (1, 17, 11, 30.00), -- Initial: 11 | Hit 3 on Oct 11 -> restocked in R3 | Current left: 11
    (1, 18, 9, 45.00),  -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 19, 14, 27.00), -- Initial: 14 | Sold: 10 | Current left: 4 (near <= 3 reorder line)
    (1, 20, 8, 24.00),  -- Initial: 8  | Sold: 0 | Current left: 8
    (1, 21, 8, 25.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 22, 10, 20.00), -- Initial: 10 | Hit 2 on Nov 10 -> restocked in R5 | Current left: 7
    (1, 23, 8, 76.00),  -- Initial: 8  | Hit 2 on Nov 10 -> restocked in R5 | Current left: 8
    (1, 24, 9, 52.00),  -- Initial: 9  | Hit 3 on Oct 8 -> restocked in R2 | Current left: 8
    (1, 25, 9, 40.00),  -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 27, 9, 51.00),  -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 28, 8, 30.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 29, 10, 28.00), -- Initial: 10 | Hit 3 on Oct 24 -> restocked in R4 | Current left: 8
    (1, 30, 10, 65.00), -- Initial: 10 | Hit 3 on Nov 8 -> restocked in R5 | Current left: 9
    (1, 31, 8, 26.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 32, 8, 25.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 33, 8, 26.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 34, 12, 20.00), -- Initial: 12 | Hit 0 on Oct 22 (R3) & 3 on Oct 31 (R5) | Current left: 11
    (1, 35, 8, 30.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 36, 9, 31.00),  -- Initial: 9  | Hit 3 on Oct 7 -> restocked in R2 | Current left: 7
    (1, 37, 10, 20.00), -- Initial: 10 | Hit 2 on Oct 23 -> restocked in R4 | Current left: 6
    (1, 38, 8, 30.00),  -- Initial: 8  | Hit 1 on Nov 8 -> restocked in R5 | Current left: 7
    (1, 39, 9, 40.00),  -- Initial: 9  | Sold: 5 | Current left: 4 (near <= 3 reorder line)
    (1, 40, 8, 23.50),  -- Initial: 8  | Sold: 0 | Current left: 8
    (1, 41, 8, 20.50),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 42, 14, 20.99), -- Initial: 14 (old wholesale $20.99) | Hit 2 on Nov 21 -> restocked in R6 | Current left: 11
    (1, 43, 11, 20.99), -- Initial: 11 | Sold: 7 | Current left: 4 (near <= 3 reorder line)
    (1, 44, 10, 21.00), -- Initial: 10 | Hit 2 on Oct 24 -> restocked in R4 | Current left: 6
    (1, 45, 8, 24.50),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 46, 8, 21.50),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 47, 8, 20.50),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 48, 8, 65.00),  -- Initial: 8  | Hit 3 on Oct 6 -> restocked in R2 | Current left: 7
    (1, 49, 10, 68.00), -- Initial: 10 | Hit 2 on Oct 11 -> restocked in R3 | Current left: 9
    (1, 52, 12, 25.00), -- Initial: 12 | Hit 3 on Nov 8 -> restocked in R5 | Current left: 6
    (1, 53, 11, 20.00), -- Initial: 11 | Sold: 7 | Current left: 4 (near <= 3 reorder line)
    (1, 54, 8, 30.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 55, 8, 24.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 56, 8, 24.00),  -- Initial: 8  | Hit 3 on Nov 8 -> restocked in R5 | Current left: 7
    (1, 57, 8, 24.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 58, 8, 34.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 59, 8, 19.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 60, 10, 28.00), -- Initial: 10 | Hit 3 on Oct 21 -> restocked in R3 | Current left: 5
    (1, 61, 10, 38.00), -- Initial: 10 | Hit 3 on Oct 23 -> restocked in R4 | Current left: 8
    (1, 62, 14, 48.00), -- Initial: 14 | Sold: 10 | Current left: 4 (near <= 3 reorder line)
    (1, 63, 8, 28.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 64, 8, 27.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 65, 9, 27.00),  -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 66, 8, 25.00),  -- Initial: 8  | Hit 3 on Oct 7 -> restocked in R2 | Current left: 7
    (1, 67, 8, 28.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 68, 8, 23.50),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 69, 10, 36.00), -- Initial: 10 | Hit 3 on Nov 10 -> restocked in R5 | Current left: 8
    (1, 70, 8, 26.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 71, 8, 27.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 72, 8, 29.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 73, 10, 21.50), -- Initial: 10 | Hit 1 on Oct 22 (R3) & 3 on Oct 31 (R5) | Current left: 9
    (1, 74, 8, 25.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 75, 8, 23.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 76, 8, 21.00),  -- Initial: 8  | Sold: 0 | Current left: 8
    (1, 77, 8, 25.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 78, 10, 23.50), -- Initial: 10 | Hit 3 on Oct 24 -> restocked in R4 | Current left: 7
    (1, 79, 8, 27.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 80, 8, 27.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 81, 8, 28.50),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 82, 8, 62.00),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 83, 8, 19.50),  -- Initial: 8  | Sold: 1 | Current left: 7
    (1, 84, 10, 52.00), -- Initial: 10 | Hit 3 on Nov 8 -> restocked in R5 | Current left: 8
    (1, 85, 12, 72.00), -- Initial: 12 | Sold: 7 | Current left: 5
    (1, 86, 8, 78.00),  -- Initial: 8  | Sold: 0 | Current left: 8
    (1, 87, 9, 76.00),  -- Initial: 9  | Sold: 3 | Current left: 6
    (1, 88, 10, 54.00), -- Initial: 10 | Sold: 4 | Current left: 6
    (1, 89, 8, 56.00),  -- Initial: 8  | Sold: 2 | Current left: 6
    (1, 90, 8, 27.00),  -- Initial: 8  | Sold: 2 | Current left: 6

    -- ================================================================================================
    -- RESTOCK 2 (2026-10-09 Fri 08:30): Discount 1 Mid-Sale Replenishment (all triggered at 3 left)
    -- ================================================================================================
    (2, 24, 8, 52.00),  -- Sapiens: 3 left -> 11 in stock | Current left: 8
    (2, 36, 8, 31.00),  -- Thinking, Fast and Slow: 3 left -> 11 in stock | Current left: 7
    (2, 48, 8, 65.00),  -- The C Programming Language: 3 left -> 11 in stock | Current left: 7
    (2, 66, 8, 25.00),  -- Predictably Irrational: 3 left -> 11 in stock | Current left: 7

    -- ================================================================================================
    -- RESTOCK 3 (2026-10-23 Fri 08:30): Book 26 New Release + Replenishments (triggered at 0–3 left)
    -- ================================================================================================
    (3, 15, 9, 17.00),  -- The Very Hungry Caterpillar (old wholesale $17.00): 3 left -> 12 | Current left: 11 (after R6)
    (3, 17, 8, 30.00),  -- A Brief History of Time: 3 left (after Sale 32) -> 11 | Current left: 11
    (3, 26, 10, 60.50), -- Bloodlines: A Memoir (released Oct 22; initial arrival): 0 -> 10 | Current left: 8
    (3, 34, 14, 20.00), -- The Silent Patient: 0 left (after Sale 57) -> 14 | Current left: 11 (after R5)
    (3, 49, 8, 68.00),  -- Effective Java: 2 left (after Sale 31) -> 10 | Current left: 9
    (3, 60, 10, 28.00), -- Carrie: 3 left (after Sale 54) -> 13 | Current left: 5
    (3, 73, 12, 21.50), -- The Housemaid: 1 left (after Sale 57) -> 13 | Current left: 9 (after R5)

    -- ================================================================================================
    -- RESTOCK 4 (2026-10-25 Sun 08:30): Discount 2 Weekend Replenishment (triggered at 2–3 left)
    -- ================================================================================================
    (4, 11, 10, 25.00), -- The Night Circus: 3 left (after Sale 63) -> 13 | Current left: 10
    (4, 29, 10, 28.00), -- Pet Sematary: 3 left (after Sale 64) -> 13 | Current left: 8
    (4, 37, 10, 20.00), -- Never Lie: 2 left (after Sale 62) -> 12 | Current left: 6
    (4, 44, 10, 21.00), -- Harry Potter and the Prisoner of Azkaban: 2 left (after Sale 65) -> 12 | Current left: 6
    (4, 61, 10, 38.00), -- The Shining: 3 left (after Sale 61) -> 13 | Current left: 8
    (4, 78, 10, 23.50), -- Mexican Gothic: 3 left (after Sale 64) -> 13 | Current left: 7

    -- ================================================================================================
    -- RESTOCK 5 (2026-11-11 Wed 08:30): Discount 3 & Bestseller Replenishment (triggered at 1–3 left)
    -- ================================================================================================
    (5, 7, 10, 19.00),  -- Pride and Prejudice: 2 left (after Sale 112) -> 12 | Current left: 8
    (5, 12, 10, 23.00), -- Beach Read: 2 left (after Sale 108) -> 12 | Current left: 7
    (5, 22, 10, 20.00), -- The Hobbit: 2 left (after Sale 111) -> 12 | Current left: 7
    (5, 23, 10, 76.00), -- To Kill a Mockingbird: 2 left (after Sale 112) -> 12 | Current left: 8
    (5, 30, 10, 65.00), -- Salt, Fat, Acid, Heat: 3 left (after Sale 109) -> 13 | Current left: 9
    (5, 34, 10, 20.00), -- The Silent Patient: 3 left (after Sale 86) -> 13 | Current left: 11
    (5, 38, 8, 30.00),  -- If He Had Been with Me: 1 left (after Sale 110) -> 9 | Current left: 7
    (5, 52, 10, 25.00), -- People We Meet on Vacation: 3 left (after Sale 108) -> 13 | Current left: 6
    (5, 56, 8, 24.00),  -- Read Between the Lines: 3 left (after Sale 108) -> 11 | Current left: 7
    (5, 69, 8, 36.00),  -- The Four Winds: 3 left (after Sale 113) -> 11 | Current left: 8
    (5, 73, 8, 21.50),  -- The Housemaid: 3 left (after Sale 86) -> 11 | Current left: 9
    (5, 84, 10, 52.00), -- Flour Water Salt Yeast: 3 left (after Sale 109) -> 13 | Current left: 8

    -- ================================================================================================
    -- RESTOCK 6 (2026-11-22 Sun 08:30): Supplier Wholesale Price Hike Replenishment (all at 2 left)
    -- ================================================================================================
    (6, 8, 12, 32.00),  -- Project Hail Mary: 2 left -> 14 (NEW wholesale $32.00) | Current left: 11
    (6, 15, 12, 19.00), -- The Very Hungry Caterpillar: 2 left -> 14 (NEW wholesale $19.00) | Current left: 11
    (6, 42, 12, 23.99); -- Harry Potter 1: 2 left -> 14 (NEW wholesale $23.99) | Current left: 11


