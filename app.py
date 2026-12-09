"""Bookshop front end: a read-only website on top of the bookstore PostgreSQL database.

Pages
  /            catalog: search by title or author, filter by category and availability
  /book/<id>   details of one book
  /reports     answers to the six inquiries listed in the report

The connection string is read from the DATABASE_URL environment variable,
so no password is stored in the code.
"""
import os

import psycopg
from flask import Flask, abort, render_template, request
from psycopg.rows import dict_row

app = Flask(__name__)
DATABASE_URL = os.environ.get("DATABASE_URL", "")


def query(sql, params=None):
    """Run one SELECT and return its rows as a list of dictionaries."""
    with psycopg.connect(DATABASE_URL, row_factory=dict_row) as conn:
        return conn.execute(sql, params or {}).fetchall()


@app.template_filter("money")
def money(value):
    return "—" if value is None else f"{value:,.2f}"


# Copies in stock = copies received in deliveries - copies sold (assumption 8 in the report)
STOCK = """
    stock AS (
        SELECT b.book_id,
               COALESCE((SELECT SUM(quantity) FROM books_restocks r WHERE r.book_id = b.book_id), 0)
             - COALESCE((SELECT SUM(quantity) FROM books_sales s WHERE s.book_id = b.book_id), 0) AS copies
        FROM books b
    )"""

# Discount active today (a book can have only one active discount at a time)
ACTIVE_DISCOUNT = """
    active_discount AS (
        SELECT bd.book_id, MAX(d.percentage) AS percentage
        FROM books_discounts bd
        JOIN discounts d ON d.discount_id = bd.discount_id
        WHERE CURRENT_DATE BETWEEN d.active_from AND d.active_to
        GROUP BY bd.book_id
    )"""

AUTHORS = """
    book_authors AS (
        SELECT ba.book_id,
               string_agg(concat_ws(' ', a.first_name, a.last_name), ', ' ORDER BY ba.author_order) AS authors
        FROM books_authors ba
        JOIN authors a ON a.author_id = ba.author_id
        GROUP BY ba.book_id
    )"""


@app.route("/")
def catalog():
    search = request.args.get("q", "").strip()
    category = request.args.get("category", type=int)
    in_stock = request.args.get("in_stock") == "1"

    conditions, params = [], {}
    if search:
        # Escape the LIKE wildcards so that a search for "50%" means the text "50%"
        escaped = search.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        params["pattern"] = f"%{escaped}%"
        conditions.append("(b.title ILIKE %(pattern)s OR ba.authors ILIKE %(pattern)s)")
    if category:
        params["category"] = category
        conditions.append("""EXISTS (
            SELECT 1 FROM books_categories bc
            WHERE bc.book_id = b.book_id AND bc.category_id IN (SELECT category_id FROM category_tree))""")
    if in_stock:
        conditions.append("s.copies > 0")
    where = ("WHERE " + " AND ".join(conditions)) if conditions else ""

    books = query(f"""
        WITH RECURSIVE
        category_tree AS (   -- the chosen category and all categories below it
            SELECT category_id FROM categories WHERE category_id = %(category)s
            UNION ALL
            SELECT c.category_id FROM categories c JOIN category_tree t ON c.parent_id = t.category_id
        ),
        {STOCK}, {ACTIVE_DISCOUNT}, {AUTHORS}
        SELECT b.book_id, b.title, b.paperback, b.publication_date,
               b.retail_price_per_book AS price, ba.authors, ad.percentage, s.copies,
               ROUND(b.retail_price_per_book * (100 - ad.percentage) / 100, 2) AS discounted_price,
               (b.publication_date > CURRENT_DATE) AS coming_soon
        FROM books b
        JOIN stock s ON s.book_id = b.book_id
        LEFT JOIN book_authors ba ON ba.book_id = b.book_id
        LEFT JOIN active_discount ad ON ad.book_id = b.book_id
        {where}
        ORDER BY b.title""", {"category": category, **params})

    categories = query("""
        WITH RECURSIVE tree AS (
            SELECT category_id, name, 0 AS depth, name::text AS path
            FROM categories WHERE parent_id IS NULL
            UNION ALL
            SELECT c.category_id, c.name, t.depth + 1, t.path || ' > ' || c.name
            FROM categories c JOIN tree t ON c.parent_id = t.category_id
        )
        SELECT category_id, name, depth FROM tree ORDER BY path""")

    return render_template("catalog.html", books=books, categories=categories,
                           search=search, category=category, in_stock=in_stock)


@app.route("/book/<int:book_id>")
def book(book_id):
    rows = query(f"""
        WITH {STOCK}, {ACTIVE_DISCOUNT}, {AUTHORS}
        SELECT b.*, p.name AS publisher, se.name AS series, ba.authors, s.copies, ad.percentage,
               ROUND(b.retail_price_per_book * (100 - ad.percentage) / 100, 2) AS discounted_price,
               (b.publication_date > CURRENT_DATE) AS coming_soon
        FROM books b
        JOIN publishers p ON p.publisher_id = b.publisher_id
        LEFT JOIN series se ON se.series_id = b.series_id
        LEFT JOIN book_authors ba ON ba.book_id = b.book_id
        JOIN stock s ON s.book_id = b.book_id
        LEFT JOIN active_discount ad ON ad.book_id = b.book_id
        WHERE b.book_id = %(id)s""", {"id": book_id})
    if not rows:
        abort(404)
    book = rows[0]

    categories = query("""
        WITH RECURSIVE path AS (   -- walk up from each category of the book to the top level
            SELECT bc.category_id AS leaf, c.category_id, c.parent_id, c.name::text AS label
            FROM books_categories bc JOIN categories c ON c.category_id = bc.category_id
            WHERE bc.book_id = %(id)s
            UNION ALL
            SELECT p.leaf, c.category_id, c.parent_id, c.name || ' > ' || p.label
            FROM path p JOIN categories c ON c.category_id = p.parent_id
        )
        SELECT leaf AS category_id, label FROM path WHERE parent_id IS NULL ORDER BY label""",
        {"id": book_id})

    discounts = query("""
        SELECT d.percentage, d.active_from, d.active_to,
               CASE WHEN CURRENT_DATE < d.active_from THEN 'upcoming'
                    WHEN CURRENT_DATE > d.active_to THEN 'ended'
                    ELSE 'active now' END AS status
        FROM books_discounts bd JOIN discounts d ON d.discount_id = bd.discount_id
        WHERE bd.book_id = %(id)s
        ORDER BY d.active_from DESC""", {"id": book_id})

    series_books = []
    if book["series_id"]:
        series_books = query("""
            SELECT book_id, title, order_in_series FROM books
            WHERE series_id = %(sid)s ORDER BY order_in_series NULLS LAST, title""",
            {"sid": book["series_id"]})

    return render_template("book.html", book=book, categories=categories,
                           discounts=discounts, series_books=series_books)


@app.route("/reports")
def reports():
    # 1. Which 5 books sold the most copies in the last month?
    top_copies = query("""
        SELECT b.book_id, b.title, SUM(bs.quantity) AS copies
        FROM books_sales bs
        JOIN sales s ON s.sale_id = bs.sale_id
        JOIN books b ON b.book_id = bs.book_id
        WHERE s.sale_date >= LOCALTIMESTAMP - INTERVAL '1 month'
        GROUP BY b.book_id, b.title
        ORDER BY copies DESC, b.title
        LIMIT 5""")

    # 2. Which 5 books generated the most revenue in the last 3 months?
    top_revenue = query("""
        SELECT b.book_id, b.title, SUM(bs.quantity * bs.price_charged_per_book) AS revenue
        FROM books_sales bs
        JOIN sales s ON s.sale_id = bs.sale_id
        JOIN books b ON b.book_id = bs.book_id
        WHERE s.sale_date >= LOCALTIMESTAMP - INTERVAL '3 months'
        GROUP BY b.book_id, b.title
        ORDER BY revenue DESC, b.title
        LIMIT 5""")

    # 3. Which 5 books in stock sold the fewest copies in the last 3 months?
    fewest_sold = query(f"""
        WITH {STOCK},
        sold AS (
            SELECT bs.book_id, SUM(bs.quantity) AS copies
            FROM books_sales bs JOIN sales s ON s.sale_id = bs.sale_id
            WHERE s.sale_date >= LOCALTIMESTAMP - INTERVAL '3 months'
            GROUP BY bs.book_id
        )
        SELECT b.book_id, b.title, COALESCE(sold.copies, 0) AS copies_sold, st.copies AS in_stock
        FROM books b
        JOIN stock st ON st.book_id = b.book_id
        LEFT JOIN sold ON sold.book_id = b.book_id
        WHERE st.copies > 0
        ORDER BY copies_sold, b.title
        LIMIT 5""")

    # 4. Which books currently have fewer than 3 copies in stock? (books not yet published are left out)
    low_stock = query(f"""
        WITH {STOCK}
        SELECT b.book_id, b.title, st.copies
        FROM books b JOIN stock st ON st.book_id = b.book_id
        WHERE st.copies < 3
          AND (b.publication_date IS NULL OR b.publication_date <= CURRENT_DATE)
        ORDER BY st.copies, b.title""")

    # 5. Which pair of books appear together most often in the same sale?
    pairs = query("""
        SELECT x.book_id AS id1, b1.title AS title1, y.book_id AS id2, b2.title AS title2,
               COUNT(*) AS sales_together
        FROM books_sales x
        JOIN books_sales y ON y.sale_id = x.sale_id AND x.book_id < y.book_id
        JOIN books b1 ON b1.book_id = x.book_id
        JOIN books b2 ON b2.book_id = y.book_id
        GROUP BY x.book_id, b1.title, y.book_id, b2.title
        ORDER BY sales_together DESC, title1, title2
        LIMIT 5""")

    # 6. What is the total revenue?
    total = query("""
        SELECT COALESCE(SUM(quantity * price_charged_per_book), 0) AS revenue,
               COUNT(DISTINCT sale_id) AS sales, COALESCE(SUM(quantity), 0) AS copies
        FROM books_sales""")[0]

    today = query("SELECT CURRENT_DATE AS today")[0]["today"]
    return render_template("reports.html", top_copies=top_copies, top_revenue=top_revenue,
                           fewest_sold=fewest_sold, low_stock=low_stock, pairs=pairs,
                           total=total, today=today)


@app.errorhandler(404)
def not_found(error):
    return render_template("message.html", title="Not found",
                           text="That page or book does not exist."), 404


@app.errorhandler(psycopg.OperationalError)
def database_unavailable(error):
    return render_template("message.html", title="Database not reachable",
                           text="Check that the DATABASE_URL setting contains your Neon connection string."), 503


if __name__ == "__main__":
    app.run(debug=True)
