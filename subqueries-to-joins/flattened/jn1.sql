USE sakila;

-- Task: List all films that feature the actor “NICK WAHLBERG.”

-- SELECT title
-- FROM film
-- WHERE film_id IN (SELECT film_id
--                   FROM film_actor
--                   WHERE actor_id = (SELECT actor_id
--                                     FROM actor
--                                     WHERE first_name = 'NICK'
--                                       AND last_name = 'WAHLBERG'))
-- ORDER BY title;

-- Goal: Flatten this into a JOIN version that returns the same result.
-- Hint: you’ll join film, film_actor, and actor.
-- WRITE YOUR SOLUTION BELOW:
SELECT title
FROM film f
JOIN film_actor af ON f.film_id = af.film_id
JOIN actor a ON af.actor_id = a.actor_id
WHERE first_name = 'NICK' and last_name = 'WAHLBERG'
ORDER BY title;