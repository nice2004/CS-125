USE sakila;

-- Usage Examples
SELECT inventory_in_stock(10);

INSERT INTO rental(rental_date, inventory_id,customer_id, staff_id)
VALUES (NOW(), 10, 3, 1);

SET @rentID = LAST_INSERT_ID(),
@balance = get_customer_balance(3, NOW());

SELECT @rentID, @balance;

INSERT INTO payment (customer_id, staff_id, rental_id, amount,  payment_date)
           VALUES(3, 1, @rentID, @balance, NOW());

-- Return a DVD

SELECT rental_id
FROM rental
WHERE inventory_id=10
AND customer_id=3
AND rental_date is NULL
INTO @rentID;

SELECT @rentID;

UPDATE rental
           SET return_date = NOW()
           WHERE rental_id = @rentID;

SELECT get_customer_balance(3, NOW());

-- Finding Overdue DVDs

SELECT CONCAT(customer.last_name, ', ', customer.first_name) AS customer,
           address.phone, film.title
           FROM rental INNER JOIN customer ON rental.customer_id = customer.customer_id
           INNER JOIN address ON customer.address_id = address.address_id
           INNER JOIN inventory ON rental.inventory_id = inventory.inventory_id
           INNER JOIN film ON inventory.film_id = film.film_id
           WHERE rental.return_date IS NULL
           AND rental_date + INTERVAL film.rental_duration DAY < CURRENT_DATE()
           ORDER BY title
           LIMIT 5;