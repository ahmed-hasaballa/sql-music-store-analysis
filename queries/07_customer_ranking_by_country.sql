-- Q7: Who is the top-spending customer in each country?
-- Why it matters: finds the key customer to target in every market.
-- RANK() keeps ties, so a country can show more than one top customer.

WITH customer_spend AS (
    SELECT
        c.Country                        AS country,
        c.FirstName || ' ' || c.LastName AS customer,
        ROUND(SUM(i.Total), 2)           AS total_spent,
        RANK() OVER (
            PARTITION BY c.Country
            ORDER BY SUM(i.Total) DESC
        )                                AS rank_in_country
    FROM Customer AS c
    JOIN Invoice  AS i ON i.CustomerId = c.CustomerId
    GROUP BY c.CustomerId
)
SELECT country, customer, total_spent
FROM customer_spend
WHERE rank_in_country = 1
ORDER BY total_spent DESC;
