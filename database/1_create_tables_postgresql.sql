-- PostgreSQL: create the database first (CREATE DATABASE bookstore; or in your hosting provider's console),
-- connect to it, and then run this script. PostgreSQL has no USE command and does not need GO.
------------------------------------------------------------------------------------------------------
CREATE TABLE publishers (
	publisher_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE CHECK (
		length(name) >= 1
		AND name NOT LIKE ' %'
		AND name NOT LIKE '% '
	),
	phone VARCHAR(16) CHECK (
		phone LIKE '+%'
		AND length(phone) BETWEEN 9 AND 16
	),
	email VARCHAR(200),
	website VARCHAR(250) CHECK (
		website LIKE 'http://%'
		OR website LIKE 'https://%'
	)
);


CREATE TABLE series (
    series_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE CHECK (
        length(name) >= 1
        AND name NOT LIKE ' %'
        AND name NOT LIKE '% '
	)
);

-----------------------------------------------------------------------------------------------------------
CREATE TABLE books (
    book_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    isbn VARCHAR(13) NOT NULL UNIQUE CHECK (
		(length(isbn) = 13 AND isbn NOT SIMILAR TO '%[^0-9]%' AND LEFT(isbn, 3) IN ('978', '979'))
		OR (
			length(isbn) = 10
			AND LEFT (isbn, 9) NOT SIMILAR TO '%[^0-9]%'
			AND RIGHT (isbn, 1) SIMILAR TO '[0-9X]'
		)
	),
    title VARCHAR(200) NOT NULL CHECK (
        length(title) >= 1
        AND title NOT LIKE ' %'
        AND title NOT LIKE '% '
    ),
    publication_date DATE,
    paperback BOOLEAN NOT NULL,
    language CHAR(2) NOT NULL CHECK (
		language SIMILAR TO '[a-z][a-z]' COLLATE "C"
	),
    pages INT CHECK (pages > 0),
    weight INT CHECK (weight > 0),
    order_in_series INT CHECK (order_in_series > 0),
    retail_price_per_book DECIMAL(8,2) CHECK (retail_price_per_book > 0),
    wholesale_price_per_book DECIMAL(8,2) CHECK (wholesale_price_per_book > 0),
    publisher_id INT NOT NULL REFERENCES publishers(publisher_id) ON DELETE NO ACTION,
    series_id INT NULL REFERENCES series(series_id) ON DELETE SET NULL
);

------------------------------------------------------------------------------------------------------
CREATE TABLE authors (
    author_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) CHECK (
        length(first_name) >= 1
        AND first_name NOT LIKE ' %'
        AND first_name NOT LIKE '% '
	),
    last_name VARCHAR(50) NOT NULL CHECK (
        length(last_name) >= 1
        AND last_name NOT LIKE ' %'
        AND last_name NOT LIKE '% '
	)
);


CREATE TABLE books_authors (
    book_id INT NOT NULL REFERENCES books(book_id) ON DELETE NO ACTION,
	author_id INT NOT NULL REFERENCES authors(author_id) ON DELETE NO ACTION,
    author_order INT NOT NULL CHECK (author_order > 0),
    PRIMARY KEY (book_id, author_id),
	UNIQUE (book_id, author_order)
);

---------------------------------------------------------------------------------------------------
CREATE TABLE discounts (
	discount_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	percentage INT NOT NULL CHECK (percentage BETWEEN 1 AND 99),
	active_from DATE NOT NULL,
	active_to DATE NOT NULL,
	CHECK (active_to >= active_from)
);


CREATE TABLE books_discounts(
	discount_id INT NOT NULL REFERENCES discounts(discount_id) ON DELETE CASCADE,
	book_id INT NOT NULL REFERENCES books(book_id) ON DELETE NO ACTION,
	PRIMARY KEY (discount_id, book_id)
);

--------------------------------------------------------------------------------------------------
CREATE TABLE sales (
	sale_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	sale_date TIMESTAMP NOT NULL DEFAULT (LOCALTIMESTAMP) CHECK (sale_date <= LOCALTIMESTAMP)
);


CREATE TABLE books_sales (
	sale_id INT NOT NULL REFERENCES sales(sale_id) ON DELETE CASCADE,
	book_id INT NOT NULL REFERENCES books(book_id) ON DELETE NO ACTION,
	quantity INT NOT NULL CHECK (quantity > 0),
	price_charged_per_book DECIMAL(8,2) NOT NULL CHECK (price_charged_per_book >= 0),
	discount_id INT NULL,
	PRIMARY KEY (sale_id, book_id),
	FOREIGN KEY (discount_id, book_id) REFERENCES books_discounts(discount_id, book_id) ON DELETE NO ACTION
);

-------------------------------------------------------------------------------------------------
CREATE TABLE restocks (
	restock_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	restock_date TIMESTAMP NOT NULL DEFAULT (LOCALTIMESTAMP) CHECK (restock_date <= LOCALTIMESTAMP)
);


CREATE TABLE books_restocks (
	restock_id INT NOT NULL REFERENCES restocks(restock_id) ON DELETE CASCADE,
	book_id INT NOT NULL REFERENCES books(book_id) ON DELETE NO ACTION,
	quantity INT NOT NULL CHECK (quantity > 0),
	price_paid_per_book DECIMAL(8,2) NOT NULL CHECK (price_paid_per_book >= 0),
	PRIMARY KEY (restock_id, book_id)
);

---------------------------------------------------------------------------------------------------
CREATE TABLE categories(
	category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(50) NOT NULL CHECK (
        length(name) >= 1
        AND name NOT LIKE ' %'
        AND name NOT LIKE '% '
	)
);


ALTER TABLE categories
	ADD parent_id INT NULL REFERENCES categories(category_id) ON DELETE NO ACTION,
	ADD UNIQUE NULLS NOT DISTINCT (parent_id, name),
	ADD CHECK (parent_id <> category_id);


CREATE TABLE books_categories(
	book_id INT NOT NULL REFERENCES books(book_id) ON DELETE NO ACTION,
	category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE NO ACTION,
	PRIMARY KEY (book_id, category_id)
);

------------------------------------------------------------------------------------------------------

-- In PostgreSQL a trigger runs a trigger function, so each trigger is written as a function plus the trigger itself.
-- FOR EACH ROW: NEW is the inserted or updated row (SQL Server's "inserted" table). The checks run after the whole statement.
CREATE FUNCTION trg__books_discounts__one_active() RETURNS trigger AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM discounts AS d1
        JOIN books_discounts AS bd ON bd.book_id = NEW.book_id AND bd.discount_id <> NEW.discount_id
        JOIN discounts AS d2 ON d2.discount_id = bd.discount_id
        WHERE d1.discount_id = NEW.discount_id
          AND d1.active_from <= d2.active_to
          AND d2.active_from <= d1.active_to
    ) THEN
        RAISE EXCEPTION 'A book can have only one active discount during a specific period.';
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg__books_discounts__one_active
AFTER INSERT OR UPDATE ON books_discounts
FOR EACH ROW EXECUTE FUNCTION trg__books_discounts__one_active();


CREATE FUNCTION trg__discounts__one_active() RETURNS trigger AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM books_discounts AS bd1
        JOIN books_discounts AS bd2 ON bd2.book_id = bd1.book_id AND bd2.discount_id <> NEW.discount_id
        JOIN discounts AS d2 ON d2.discount_id = bd2.discount_id
        WHERE bd1.discount_id = NEW.discount_id
          AND NEW.active_from <= d2.active_to
          AND d2.active_from <= NEW.active_to
    ) THEN
        RAISE EXCEPTION 'A book can have only one active discount during a specific period.';
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg__discounts__one_active
AFTER UPDATE ON discounts
FOR EACH ROW EXECUTE FUNCTION trg__discounts__one_active();

------------------------------------------------------------------------------------------------------

CREATE INDEX IX__books__publisher_id ON books (publisher_id);
CREATE INDEX IX__books__series_id ON books (series_id);
CREATE INDEX IX__books_authors__author_id ON books_authors (author_id);
CREATE INDEX IX__books_sales__book_id ON books_sales (book_id);
CREATE INDEX IX__books_sales__discount_id ON books_sales (discount_id);
CREATE INDEX IX__books_restocks__book_id ON books_restocks (book_id);
CREATE INDEX IX__books_discounts__book_id ON books_discounts (book_id);
CREATE INDEX IX__books_categories__category_id ON books_categories (category_id);
