# Bookshop front end

A small read-only website for the bookstore PostgreSQL database (Flask + psycopg).

- **Catalog** (`/`): search by title or author, filter by category and availability; shows price, today's discount and stock.
- **Book page** (`/book/<id>`): details, categories, discounts and other books in the series.
- **Reports** (`/reports`): answers to the six inquiries from the database report.

The database connection string is read from the `DATABASE_URL` environment variable. Never put it in the code.

## Run on your computer (optional)

```powershell
cd D:\Yen_SQL_Server\bookstore_frontend
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
$env:DATABASE_URL = "paste your Neon connection string here"
flask --app app run
```

Open http://127.0.0.1:5000

## Deploy on Render (free)

- Build command: `pip install -r requirements.txt`
- Start command: `gunicorn app:app`
- Environment variable: `DATABASE_URL` = your Neon connection string
