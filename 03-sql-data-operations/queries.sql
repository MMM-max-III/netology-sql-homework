-- Практическое задание «Операции с данными в SQL»
USE sakila;

-- Задание 1
SELECT DISTINCT district
FROM address
WHERE district LIKE 'K%a'
  AND district NOT LIKE '% %'
ORDER BY district;

-- Задание 2
SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
FROM payment
WHERE payment_date >= '2005-06-15'
  AND payment_date < '2005-06-19'
  AND amount > 10.00
ORDER BY payment_date, payment_id;

-- Задание 3
SELECT rental_id, rental_date, inventory_id, customer_id, return_date, staff_id
FROM rental
ORDER BY rental_date DESC
LIMIT 5;

-- Задание 4
SELECT
    customer_id,
    store_id,
    REPLACE(LOWER(first_name), 'll', 'pp') AS first_name,
    LOWER(last_name) AS last_name,
    email,
    address_id,
    active,
    create_date,
    last_update
FROM customer
WHERE active = 1
  AND first_name IN ('Kelly', 'Willie')
ORDER BY customer_id;

-- Задание 5*
SELECT
    SUBSTRING_INDEX(email, '@', 1) AS email_local_part,
    SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM customer;

-- Задание 6*
SELECT
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(LOWER(email), '@', 1), 1)),
        SUBSTRING(SUBSTRING_INDEX(LOWER(email), '@', 1), 2)
    ) AS email_local_part,
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(LOWER(email), '@', -1), 1)),
        SUBSTRING(SUBSTRING_INDEX(LOWER(email), '@', -1), 2)
    ) AS email_domain
FROM customer;
