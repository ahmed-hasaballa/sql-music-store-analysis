# SQL Music Store Analysis

Answering business questions for a digital music store with **SQL**, using the [Chinook](https://github.com/lerocha/chinook-database) sample database (SQLite).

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
| 2 | Which countries bring the most revenue? | [02_revenue_by_country.sql](queries/02_revenue_by_country.sql) | ✅ |
| 3 | How does revenue change year over year? | [03_revenue_over_time.sql](queries/03_revenue_over_time.sql) | ✅ |
| 4 | Which genres earn the most revenue? | [04_top_genres.sql](queries/04_top_genres.sql) | ✅ |
| 5 | Who are the best-selling artists? | [05_top_artists.sql](queries/05_top_artists.sql) | ✅ |
| 6 | How much revenue does each sales agent bring in? | [06_sales_agent_performance.sql](queries/06_sales_agent_performance.sql) | ✅ |
| 7 | Who is the top customer in each country? | [07_customer_ranking_by_country.sql](queries/07_customer_ranking_by_country.sql) | ✅ |

## Findings

**Q1: Top customers.** Helena Holý (Czech Republic) spent the most at $49.62. Every top-10 customer placed exactly 7 invoices, so the difference between them comes from how much they spent per order, not how often they bought.

**Q2: Revenue by country.** The USA leads with 13 customers and $523 (22% of all revenue); together with Canada it makes up 35%. Across the top 10 countries, revenue per customer is similar ($37–47), so a country's revenue depends on how many customers it has. Growth means winning more customers in more countries, not selling more to each one.

**Q3: Revenue over time.** Yearly revenue is flat at $450–481, with exactly 83 invoices in each year from 2009 to 2012. There is no growth trend, and 2013 was the weakest year since 2009 ($450.58).

**Q4: Top genres.** Rock alone brings 35.5% of revenue, and the top four genres (Rock, Latin, Metal, Alternative & Punk) bring 73.5%. TV Shows sold only 47 items but earned $93.53, because video content is priced at $1.99 against $0.99 for music.

**Q5: Top artists.** Iron Maiden sold the most tracks (140), followed by U2 and Metallica. The TV series *Lost* sold only 41 items but earned $81.59, nearly double artists with the same volume, for the same pricing reason as in Q4.

**Q6: Sales agents.** Jane Peacock brings the most revenue ($833, 36% of the total). Revenue per customer is almost the same for all three agents ($38.77–40.01), so the gap comes from how many customers each agent was assigned, not from how well they sell.

**Q7: Top customer per country.** The query covers 24 countries. The United Kingdom has a three-way tie at $37.62, which is why the query uses `RANK()`: unlike `ROW_NUMBER()`, it keeps every tied customer.

## Skills shown

`JOIN` · `GROUP BY` · aggregate functions · subqueries · date functions · CTEs · window functions (`RANK`, `LAG`)

## How to run

```bash
pip install -r requirements.txt
python run_query.py queries/01_top_customers.sql
```

You can also open `data/chinook.sqlite` in any SQLite tool such as [DB Browser for SQLite](https://sqlitebrowser.org/).

## Author

**Ahmed Samir**, Data Analyst · [LinkedIn](https://www.linkedin.com/in/ahmed-samir-897a92367/)
