-- Q4: Which music genres earn the most revenue?
-- Why it matters: guides which genres to promote and stock more of.

SELECT
    g.Name                                      AS genre,
    SUM(il.Quantity)                            AS tracks_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)   AS revenue,
    ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
          / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS revenue_share_pct
FROM InvoiceLine AS il
JOIN Track       AS t ON t.TrackId = il.TrackId
JOIN Genre       AS g ON g.GenreId = t.GenreId
GROUP BY g.GenreId
ORDER BY revenue DESC
LIMIT 10;
