USE sakila;

-- Task: For each store, show the store ID and the total amount of payments received.

-- SELECT s.store_id,
--        (SELECT SUM(p.amount)
--         FROM payment p
--                  INNER JOIN staff st ON p.staff_id = st.staff_id
--         WHERE st.store_id = s.store_id) AS total_revenue
-- FROM store s
-- ORDER BY store_id;

-- Goal: Flatten this scalar subquery into a single query using JOINs and GROUP BY.
-- WRITE YOUR SOLUTION BELOW:

Select s.store_id, SUM(p.amount)
From store s
Inner join staff st ON s.store_id = st.staff_id
Inner Join payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id
ORDER BY s.store_id;