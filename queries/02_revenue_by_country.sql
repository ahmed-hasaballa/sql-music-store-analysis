-- Q2: Which countries bring the most revenue, and how many customers does each have?
-- Why it matters: shows where to focus marketing and where the store is under-represented.

SELECT
    i.BillingCountry                                    AS country,
    COUNT(DISTINCT i.CustomerId)                        AS customers,
    COUNT(i.InvoiceId)                                  AS invoices,
    ROUND(SUM(i.Total), 2)                              AS revenue,
    ROUND(SUM(i.Total) / COUNT(DISTINCT i.CustomerId), 2) AS revenue_per_customer
FROM Invoice AS i
GROUP BY i.BillingCountry
ORDER BY revenue DESC
LIMIT 10;
