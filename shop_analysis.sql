SELECT * FROM shopping_analysis.customer_shopping;SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    SUM(`Purchase Amount (USD)`) AS total_revenue
FROM customer_shopping
GROUP BY age_group
ORDER BY total_revenue DESC;


SELECT
    `Subscription Status`,
    COUNT(`Customer ID`) AS repeat_buyers
FROM customer_shopping
WHERE `Previous Purchases` > 5
GROUP BY `Subscription Status`;

WITH item_counts AS (
    SELECT
        `Category` AS category,
        `Item Purchased` AS item_purchased,
        COUNT(*) AS total_orders
    FROM customer_shopping
    GROUP BY `Category`, `Item Purchased`
),
ranked_items AS (
    SELECT
        category,
        item_purchased,
        total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_orders DESC
        ) AS item_rank
    FROM item_counts
)
SELECT
    item_rank,
    category,
    item_purchased,
    total_orders
FROM ranked_items
WHERE item_rank <= 3
ORDER BY category, item_rank;


SELECT * FROM rental
WHERE return_date is null;


WITH low_rentals AS (
     SELECT inventory_id, COUNT(*)
        FROM rental r
        GROUP BY inventory_id HAVING COUNT(*)<=1
        )

SELECT  c.first_name,c.last_name,c.email, COUNT(*) AS rental_count FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
GROUP BY c.customer_id,c.first_name,c.last_name,c.email;

SELECT r.rental_id, c.first_name,c.last_name,c.email, COUNT(*) AS rental_count FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
GROUP BY c.first_name,c.last_name,c.email;

SELECT date(rental_date) d, COUNT(*) FROM rental
GROUP BY date(rental_date);

SELECT DISTINCT last_name FROM customer;

SELECT r.rental_id, r.rental_date,r.customer_id,
concat(c.first_name,' ', c.last_name) FROM rental r
JOIN customer c ON c.customer_id = r.rental_id
WHERE date(r.rental_date) = '2005-07-10';



SELECT  DISTINCT title FROM film
WHERE release_year = '2006-05-26';

SELECT * FROM customer
WHERE active = 1;


SELECT f.title, f.description FROM film f
WHERE f.special_features LIKE '%Deleted scenes%';

SELECT title, rental_rate FROM film
WHERE rating='PG-13' AND rental_rate <=2.99;


SELECT * FROM film;

SELECT title, release_year, length FROM film
ORDER BY LENGTH desc;

SELECT * FROM payment;
