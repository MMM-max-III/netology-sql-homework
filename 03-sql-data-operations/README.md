# Практическое задание с самопроверкой «Операции с данными в SQL»

Автор: Murad (`MMM-max-III`).

Все запросы собраны в файле [`queries.sql`](queries.sql) и проверены на восстановленной базе Sakila. Полный проверочный вывод — в [`execution-output.txt`](execution-output.txt).

## Задание 1

```sql
SELECT DISTINCT district
FROM address
WHERE district LIKE 'K%a'
  AND district NOT LIKE '% %'
ORDER BY district;
```

Результат: `Kaduna`, `Kalmykia`, `Kanagawa`, `Karnataka`, `Kerala`, `Kitaa`, `Kütahya`.

## Задание 2

Для включительного интервала 15–18 июня использовано условие `payment_date >= '2005-06-15' AND payment_date < '2005-06-19'`: оно корректно учитывает время внутри суток 18 июня.

```sql
SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
FROM payment
WHERE payment_date >= '2005-06-15'
  AND payment_date < '2005-06-19'
  AND amount > 10.00
ORDER BY payment_date, payment_id;
```

Найдено 7 платежей; их вывод есть в `execution-output.txt`.

## Задание 3

```sql
SELECT rental_id, rental_date, inventory_id, customer_id, return_date, staff_id
FROM rental
ORDER BY rental_date DESC
LIMIT 5;
```

## Задание 4

```sql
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
```

`REPLACE` применяется после перевода имени в нижний регистр, поэтому `Kelly` преобразуется в `keppy`, а `Willie` — в `wippie`.

## Задание 5*

```sql
SELECT
    SUBSTRING_INDEX(email, '@', 1) AS email_local_part,
    SUBSTRING_INDEX(email, '@', -1) AS email_domain
FROM customer;
```

## Задание 6*

```sql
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
```
