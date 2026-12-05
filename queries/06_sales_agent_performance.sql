-- Q6: How much revenue does each sales support agent bring in?
-- Why it matters: compares agent performance fairly (total and per customer).

SELECT
    e.FirstName || ' ' || e.LastName                      AS agent,
    e.HireDate                                            AS hire_date,
    COUNT(DISTINCT c.CustomerId)                          AS customers,
    ROUND(SUM(i.Total), 2)                                AS revenue,
    ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2) AS revenue_per_customer
FROM Employee AS e
JOIN Customer AS c ON c.SupportRepId = e.EmployeeId
JOIN Invoice  AS i ON i.CustomerId   = c.CustomerId
GROUP BY e.EmployeeId
ORDER BY revenue DESC;
