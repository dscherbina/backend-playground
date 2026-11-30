-- Завдання 1
SELECT *,
       CASE WHEN amount < 2 THEN 'Cheap' ELSE 'Expensive' END AS price_category
FROM payment;

-- Завдання 2
SELECT first_name, last_name, COALESCE(email, 'No Email') AS email
FROM customer;

-- Завдання 3
SELECT *
FROM film
WHERE film_id IN (SELECT film_id FROM film WHERE rental_rate = 0.99);

-- Завдання 4
SELECT *
FROM film
WHERE film_id NOT IN (SELECT film_id FROM inventory);

-- Завдання 5
WITH avg_payment AS (
    SELECT AVG(amount) AS avg_amount
    FROM payment
)
SELECT customer_id, first_name, last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM payment
    WHERE amount > (SELECT avg_amount FROM avg_payment)
);

-- Завдання 6
SELECT c.first_name,
       c.last_name,
       COALESCE(COUNT(r.rental_id), 0) AS rentals_count
FROM customer c
LEFT JOIN rental r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Завдання 7
WITH rental_days AS (
    SELECT customer_id,
           EXTRACT(EPOCH FROM (return_date - rental_date)) / 86400 AS days
    FROM rental
)
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental_days rd ON rd.customer_id = c.customer_id
WHERE rd.days > (SELECT AVG(days) FROM rental_days);

-- Завдання 8
WITH action_films AS (
    SELECT f.title, f.length, f.rental_rate
    FROM film f
    JOIN film_category fc ON fc.film_id = f.film_id
    JOIN category c ON c.category_id = fc.category_id
    WHERE c.name = 'Action'
)
SELECT title, length, rental_rate
FROM action_films
ORDER BY length DESC;

-- Завдання 9
SELECT city
FROM city
WHERE city_id IN (
    SELECT a.city_id
    FROM customer c
    JOIN address a ON a.address_id = c.address_id
    GROUP BY a.city_id
    HAVING COUNT(*) > 3
);

-- Завдання 10
WITH film_avg AS (
    SELECT f.title,
           AVG(EXTRACT(EPOCH FROM (r.return_date - r.rental_date)) / 86400) AS avg_days
    FROM rental r
    JOIN inventory i ON i.inventory_id = r.inventory_id
    JOIN film f ON f.film_id = i.film_id
    GROUP BY f.film_id, f.title
)
SELECT title, ROUND(avg_days, 2) AS avg_days
FROM film_avg
WHERE avg_days > 3;
