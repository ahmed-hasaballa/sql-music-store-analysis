-- Q5: Who are the 10 best-selling artists by number of tracks sold?
-- Why it matters: identifies artists worth featuring in promotions.

SELECT
    ar.Name                                     AS artist,
    SUM(il.Quantity)                            AS tracks_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)   AS revenue
FROM InvoiceLine AS il
JOIN Track       AS t  ON t.TrackId   = il.TrackId
JOIN Album       AS al ON al.AlbumId  = t.AlbumId
JOIN Artist      AS ar ON ar.ArtistId = al.ArtistId
GROUP BY ar.ArtistId
ORDER BY tracks_sold DESC
LIMIT 10;
