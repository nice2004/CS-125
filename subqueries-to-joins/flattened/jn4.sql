USE sakila;

-- Task: List all customers who have rented a film in the “Action” category.

-- SELECT first_name, last_name
-- FROM customer
-- WHERE customer_id IN (SELECT r.customer_id
--                       FROM rental r
--                                INNER JOIN inventory i ON r.inventory_id = i.inventory_id
--                       WHERE i.film_id IN (SELECT fc.film_id
--                                           FROM film_category fc
--                                                    INNER JOIN category c ON fc.category_id = c.category_id
--                                           WHERE c.name = 'Action'))
-- ORDER BY first_name, last_name;

-- Goal: Flatten all subqueries into a multi-join query that produces the same results.
-- Hint: You’ll likely end up with around 4 tables joined together.
-- WRITE YOUR SOLUTION BELOW:

Select DISTINCT first_name, last_name
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
JOIN inventory i on r.inventory_id = i.inventory_id
JOIN film_category fc on i.film_id = fc.film_id
JOIN category ct on fc.category_id = ct.category_id
WHERE ct.name = 'Action'
ORDER BY first_name, last_name;