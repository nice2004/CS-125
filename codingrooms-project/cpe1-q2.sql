-- CS 125 — Exam (Programming Portion) — Q2
-- Task: List all films in the Family category that cost 15 or less to replace.
-- Output columns: title, replacement_cost
-- ORDER BY: title (A→Z) only
-- Tables: film, category, film_category
-- Join style: manual joins in WHERE (no JOIN keyword), no aliases.

USE sakila;
-- Write exactly ONE SELECT statement below (end with a semicolon).

Show columns from film;
Show columns from category;
Show columns from film_category;


SELECT title, replacement_cost
FROM film, category, film_category
Where category.name = 'Family Category' and replacement_cost >= 15
ORDER BY title ASC;
