# Bookshop: view-only web app

A small read-only website for the bookstore PostgreSQL database, built with Flask and psycopg.
It runs for free on **Render** (web app) with the database on **Neon** (PostgreSQL).

**Live demo:** [https://bookstore-6u0v.onrender.com/](https://bookstore-6u0v.onrender.com/)
(on the free plan the site sleeps when unused, so the first visit can take about a minute to load)

This is version **v1.0.1**, a simple **view-only** version: visitors can browse the data, but nothing can be added, changed or deleted through the website.

## Features

| Page | Address | What it shows |
|---|---|---|
| Catalog | `/` | All books; search by title or author; filter by category and "in stock only"; format, price, today's discount and copies in stock |
| Book | `/book/<id>` | ISBN, publisher, publication date, format, language, pages, weight, series, categories, discounts and other books in the series |
| Reports | `/reports` | Answers to the six inquiries from the database report: best sellers, top revenue, slow sellers, low stock, books bought together and total revenue |

## How it fits together

```
Browser  ──►  Render (Flask app run by gunicorn)  ──►  Neon (PostgreSQL database)
```

The app reads the database connection string from the `DATABASE_URL` environment variable.
The connection string is never stored in the code or in this repository.

## Repository contents

| File or folder | Purpose |
|---|---|
| `app.py` | The Flask application: pages and SQL queries |
| `templates/` | HTML templates for the pages |
| `static/style.css` | Styling |
| `requirements.txt` | Python packages that Render installs |
| `database/` | SQL scripts that create and fill the database |
| `.gitignore` | Files that Git should ignore |

The `database/` folder contains:

| Script | Purpose | Run it during deployment? |
|---|---|---|
| `1_create_tables_postgresql.sql` | Creates the tables, constraints, triggers and indexes | **Yes**, first |
| `2_insert_data_postgresql.sql` | Inserts the sample data | **Yes**, second |
| `3_update_delete_postgresql.sql` | Demonstrates updates and deletes | No (demo only; it changes the data) |
| `4_drop_postgresql.sql` | Deletes all data and tables | **No** (it removes everything) |

## What you need

- A **GitHub** account with this repository
- A **Neon** account: [neon.com](https://neon.com) (free plan, no credit card)
- A **Render** account: [render.com](https://render.com) (free plan, no credit card)

---

## Part 1: Create the database on Neon

### 1.1 Create a project

1. Sign in to the [Neon Console](https://console.neon.tech).
2. Click **New Project**.
3. Enter a project name, for example `bookstore`. Keep the suggested Postgres version and choose the region closest to you.
4. Click **Create**.

Every new project already contains an empty database called **`neondb`**. This guide uses that database.

### 1.2 Create the tables and load the data

1. In your project, open **SQL Editor** in the left sidebar.
2. Check that the database selector at the top of the editor shows **`neondb`**.
3. Open `database/1_create_tables_postgresql.sql`, copy its whole content into the editor and click **Run**.
4. Clear the editor, then do the same with `database/2_insert_data_postgresql.sql`.

**Alternative with psql** (if PostgreSQL's command-line client is installed). Use the connection string from step 1.4:

```bash
psql "YOUR_CONNECTION_STRING" -f database/1_create_tables_postgresql.sql
psql "YOUR_CONNECTION_STRING" -f database/2_insert_data_postgresql.sql
```

### 1.3 Check the data

Run this in the SQL Editor:

```sql
SELECT COUNT(*) FROM books;
```

The result should be **90**.

### 1.4 Copy the connection string

1. In your project, click **Connect** in the top navigation.
2. In the **Connect to your branch** window, choose:
   - **Branch:** the default branch
   - **Database:** `neondb`
   - **Role:** the suggested role
   - **Connection pooling:** on (the default)
3. Click the copy icon next to the connection string.

It looks like this (yours has a real user, password and host):

```
postgresql://USER:PASSWORD@ep-example-123456-pooler.eu-central-1.aws.neon.tech/neondb?sslmode=require&channel_binding=require
```

Keep it private: it contains your database password.

---

## Part 2: Deploy the web app on Render

### 2.1 Create the web service

1. Sign in to the [Render Dashboard](https://dashboard.render.com) with your GitHub account.
2. Click **New** and choose **Web Service**.
3. Choose **GitHub** as the source and select this repository.
   If the repository is not listed, click the option to configure GitHub access and allow Render to see it.

### 2.2 Fill in the settings

| Setting | Value |
|---|---|
| Name | any name, for example `bookstore`; it becomes part of the address |
| Language | `Python 3` |
| Branch | `main` |
| Region | the region closest to your Neon database |
| Root Directory | leave empty |
| Build Command | `pip install -r requirements.txt` |
| Start Command | `gunicorn app:app` |
| Instance Type | **Free** |

### 2.3 Add the database connection

In the **Environment Variables** section:

| Key | Value |
|---|---|
| `DATABASE_URL` | the Neon connection string from step 1.4 |

Paste the string exactly as copied: no quotation marks and no spaces.

### 2.4 Deploy

1. Click **Deploy Web Service**.
2. Watch the log. The first deploy takes a few minutes and ends with a message that the service is live.
3. Open the address shown at the top of the page; it ends in `.onrender.com`.

You should see the catalog with 90 books.

---

## Updating the app

| What you change | What to do |
|---|---|
| Code (`app.py`, templates, styles) | Commit to `main`. Render redeploys automatically. |
| Data in the database | Run SQL in the Neon **SQL Editor**. No redeploy is needed; the website shows the new data at once. |
| Connection string or database password | In Render, open the service, go to **Environment**, edit `DATABASE_URL` and save. Render redeploys with the new value. |

## Free plan behaviour

- **Render** puts a free web service to sleep after 15 minutes without visitors. The next visit wakes it up, which takes about a minute.
- **Neon** pauses the database after 5 minutes without queries and wakes it up automatically on the next query, usually in well under a second.
- **Neon's free plan** includes 1 GB of storage per project, far more than this database needs.

## Troubleshooting

| Symptom | Likely cause and fix |
|---|---|
| Page says **"Database not reachable"** | `DATABASE_URL` is missing or wrong in Render. Copy it again from Neon (step 1.4) and save it under **Environment**. |
| Catalog shows **0 books** | The scripts were run in a different database from the one in the connection string. Check that both use `neondb` (step 1.2 and step 1.4). |
| Error that a table **does not exist** | Script 1 was not run, or was run in another database. Run it in `neondb`. |
| **Build failed** in the Render log | Check that `requirements.txt` is in the root of the repository and that the Build Command is exactly `pip install -r requirements.txt`. |
| **Deploy failed** or "Application error" | Check that the Start Command is exactly `gunicorn app:app` and that `app.py` is in the root of the repository. Open **Logs** in Render for details. |
| The site takes about a minute to open | Normal on the free plan after 15 minutes without visitors (see above). |

## Security notes

- The connection string is stored only in Render's environment variables. Never commit it to the repository.
- The app is read-only: it runs only `SELECT` queries, and user input is always passed to the database as query parameters.
- The **Reports** page is public, so anyone with the address can see the sales and revenue figures.

## Versions

| Version | Description |
|---|---|
| v1.0.0 | Simple view-only version: catalog, book details and reports |
| v1.0.1 | Data fixes: current prices, wholesale price = price paid, Tiger's Mouth removed from the first delivery, most specific categories only; new UPDATE demos |
