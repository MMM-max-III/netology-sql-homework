# Практическое задание с самопроверкой «Работа с данными (DDL/DML)»

Автор: Murad (`MMM-max-III`).

## Выполнение

Я поднял чистый MySQL-совместимый инстанс MariaDB 11.4, создал пользователя `sys_temp`, выдал права, восстановил учебную базу Sakila и проверил список таблиц.

Полный SQL-скрипт: [`solution.sql`](solution.sql).

### 1. Пользователь, права и восстановление базы

Основные команды:

```sql
CREATE USER IF NOT EXISTS 'sys_temp'@'localhost' IDENTIFIED BY 'password';
SELECT user, host FROM mysql.user ORDER BY user, host;
GRANT ALL PRIVILEGES ON *.* TO 'sys_temp'@'localhost' WITH GRANT OPTION;
SHOW GRANTS FOR 'sys_temp'@'localhost';
ALTER USER 'sys_temp'@'localhost' IDENTIFIED WITH mysql_native_password BY 'password';
```

Дамп Sakila восстанавливался командами:

```bash
mysql -u root -p < sakila-schema.sql
mysql -u root -p sakila < sakila-data.sql
```

Затем выполнено переподключение от имени `sys_temp` и проверен список таблиц. Фактический вывод команд сохранён в [`execution-output.txt`](execution-output.txt). В качестве консольного аналога ER-диаграммы использован вывод `SHOW TABLES`, что допускается условием задания.

### 2. Таблица первичных ключей

| Таблица | Первичный ключ |
|---|---|
| `actor` | `actor_id` |
| `address` | `address_id` |
| `category` | `category_id` |
| `city` | `city_id` |
| `country` | `country_id` |
| `customer` | `customer_id` |
| `film` | `film_id` |
| `film_actor` | `actor_id, film_id` |
| `film_category` | `film_id, category_id` |
| `film_text` | `film_id` |
| `inventory` | `inventory_id` |
| `language` | `language_id` |
| `payment` | `payment_id` |
| `rental` | `rental_id` |
| `staff` | `staff_id` |
| `store` | `store_id` |

Проверка через `information_schema` сохранена в [`primary-keys-output.txt`](primary-keys-output.txt).

### 3*. Ограничение прав

Если права были выданы только на базу `sakila`, права на изменение данных отзываются так:

```sql
REVOKE INSERT, UPDATE, DELETE ON sakila.* FROM 'sys_temp'@'localhost';
SHOW GRANTS FOR 'sys_temp'@'localhost';
```

Важно: если пользователю заранее выданы глобальные права `ON *.*`, отдельный `REVOKE` только на `sakila.*` не отменит глобальные права. В таком случае нужно пересмотреть исходную модель выдачи привилегий и выдавать права не глобально, а на конкретную базу.
