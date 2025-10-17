USE sakila;

-- Task: List all customers who have rented at least one film from every category.

-- SELECT c.customer_id, c.first_name, c.last_name
-- FROM customer AS c
-- WHERE NOT EXISTS (SELECT 1
--                   FROM category AS cat
--                   WHERE NOT EXISTS (SELECT 1
--                                     FROM rental AS r
--                                              INNER JOIN inventory AS i
--                                                         ON i.inventory_id = r.inventory_id
--                                              INNER JOIN film_category AS fc
--                                                         ON fc.film_id = i.film_id
--                                     WHERE r.customer_id = c.customer_id
--                                       AND fc.category_id = cat.category_id))
-- ORDER BY c.last_name, c.first_name;

-- Goal: Flatten the double NOT EXISTS into a single query that compares each customer's
--       number of rented categories to the total number of categories.
-- Hint: COUNT(DISTINCT fc.category_id) and a CROSS JOIN with (SELECT COUNT(*) FROM category)
--       will help you achieve equivalence.
-- WRITE YOUR SOLUTION BELOW:

-- How many categories do I have and then do the mismatch?
    -- only the ones who have rented from every category

SELECT distinct c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
JOIN inventory i on r.inventory_id = i.inventory_id
JOIN film_category fc on i.film_id = fc.film_id
JOIN category ct on fc.category_id = ct.category_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(distinct ct.category_id) = (select count(*) from category)
ORDER BY c.last_name, c.first_name;