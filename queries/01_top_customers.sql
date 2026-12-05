-- Q1: Who are the 10 customers that spent the most?
-- Why it matters: these are the most valuable customers to keep happy.

SELECT
    c.FirstName || ' ' || c.LastName AS customer,
    c.Country                        AS country,
    COUNT(i.InvoiceId)               AS invoices,
    ROUND(SUM(i.Total), 2)           AS total_spent
FROM Customer AS c
JOIN Invoice  AS i ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
ORDER BY total_spent DESC
LIMIT 10;
