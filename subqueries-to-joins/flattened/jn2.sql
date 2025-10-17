USE sakila;

-- Task: Find all customers who have ever made a payment.

-- SELECT first_name, last_name
-- FROM customer c
-- WHERE EXISTS (SELECT 1
--               FROM payment p
--               WHERE p.customer_id = c.customer_id)
-- ORDER BY first_name, last_name;

-- Goal: Flatten it into an equivalent JOIN query.
-- Hint: The EXISTS condition behaves like an inner join — remember to remove duplicates.
-- WRITE YOUR SOLUTION BELOW:
SELECT DISTINCT first_name, last_name
FROM customer c
Join payment p ON p.customer_id = c.customer_id
ORDER BY first_name, last_name;