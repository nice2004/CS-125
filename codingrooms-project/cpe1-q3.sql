-- CS 125 — Exam (Programming Portion) — Q3
-- Task: Show the distinct customers who have rented at least one Classics film.
-- Output columns: customer_id, first_name, last_name
-- ORDER BY: last_name (A→Z) only
-- Tables: category, film_category, film, inventory, rental, customer
-- Join style: manual joins in WHERE (no JOIN keyword), no aliases.
-- Deduplicate with DISTINCT.

USE sakila;

Show columns from rental;
-- Write exactly ONE SELECT statement below (end with a semicolon).
SELECT DISTINCT customer_id, first_name, last_name
FROM category, film_category, film, inventory, rental, customer
Where film.title >= 'classic film'
ORDER BY last_name Asc;
