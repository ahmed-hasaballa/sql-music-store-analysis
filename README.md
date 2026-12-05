# SQL Music Store Analysis

Answering business questions for a digital music store with **SQL**, using the [Chinook](https://github.com/lerocha/chinook-database) sample database (SQLite).

> 🚧 Work in progress: queries are being added one question at a time.

## Dataset

Chinook models an online music store between **2009 and 2013**:

| Table | Rows | What it holds |
|---|---:|---|
| Customer | 59 | Customers and their country |
| Invoice | 412 | Purchases and their totals |
| InvoiceLine | 2,240 | Tracks bought on each invoice |
| Track / Album / Artist / Genre | 3,503 / 347 / 275 / 25 | The music catalogue |
| Employee | 8 | Sales support agents |

The database file is in `data/chinook.sqlite` (Chinook is MIT-licensed, see `data/CHINOOK_LICENSE.md`).

## Business Questions

| # | Question | Query | Status |
|---|---|---|---|
| 1 | Who are the 10 customers that spent the most? | [01_top_customers.sql](queries/01_top_customers.sql) | ✅ |
| 2 | Which countries bring the most revenue? | [02_revenue_by_country.sql](queries/02_revenue_by_country.sql) | ⏳ |
| 3 | How does revenue change month by month? | [03_monthly_revenue.sql](queries/03_monthly_revenue.sql) | ⏳ |
| 4 | Which genres earn the most revenue? | [04_top_genres.sql](queries/04_top_genres.sql) | ⏳ |
| 5 | Who are the best-selling artists? | [05_top_artists.sql](queries/05_top_artists.sql) | ⏳ |
| 6 | How much revenue does each sales agent bring in? | [06_sales_agent_performance.sql](queries/06_sales_agent_performance.sql) | ⏳ |
| 7 | Who is the top customer in each country? | [07_customer_ranking_by_country.sql](queries/07_customer_ranking_by_country.sql) | ⏳ |

## Findings

**Q1: Top customers.** Helena Holý (Czech Republic) spent the most at $49.62. Every top-10 customer placed exactly 7 invoices, so the difference between them comes from how much they spent per order, not how often they bought.

## Skills shown

`JOIN` · `GROUP BY` · aggregate functions · date functions · CTEs · window functions (`RANK`)

## How to run

```bash
pip install -r requirements.txt
python run_query.py queries/01_top_customers.sql
```

You can also open `data/chinook.sqlite` in any SQLite tool such as [DB Browser for SQLite](https://sqlitebrowser.org/).

## Author

**Ahmed Samir**, Data Analyst · [LinkedIn](https://www.linkedin.com/in/ahmed-samir-897a92367/)
