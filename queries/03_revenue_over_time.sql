-- Q3: How does revenue change over time (2009-2013)?
-- Why it matters: reveals growth, decline or seasonality in sales.
-- Yearly totals with year-over-year change, using the LAG window function.

WITH yearly AS (
    SELECT
        strftime('%Y', InvoiceDate) AS year,
        COUNT(*)                    AS invoices,
        ROUND(SUM(Total), 2)        AS revenue
    FROM Invoice
    GROUP BY year
)
SELECT
    year,
    invoices,
    revenue,
    ROUND(revenue - LAG(revenue) OVER (ORDER BY year), 2) AS change_vs_last_year
FROM yearly
ORDER BY year;
