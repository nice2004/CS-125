-- CS 125 — Exam (Programming Portion) — Q1
-- Task: List the first 5 actors alphabetically by last name.
-- Output columns: actor_id, first_name, last_name
-- ORDER BY: last_name (A→Z). If there are ties on last_name, break ties by first_name (A→Z).
--   Note: ORDER BY can take multiple columns, separated by commas. The second column
--   is only used when the first column has a tie.
-- LIMIT: 5
-- Table: actor

-- Write exactly ONE SELECT statement below (end with a semicolon).
USE sakila;

SHOW COLUMNS from actor;
Select actor_id, first_name, last_name
FROM actor
ORDER BY last_name Asc
Limit 5; 

