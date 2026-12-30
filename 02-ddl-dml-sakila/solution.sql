-- Практическое задание «Работа с данными (DDL/DML)»
-- Команды приведены для MySQL 8.0+.

-- 1.2. Создание учётной записи
CREATE USER IF NOT EXISTS 'sys_temp'@'localhost' IDENTIFIED BY 'password';

-- 1.3. Список пользователей
SELECT user, host FROM mysql.user ORDER BY user, host;

-- 1.4. Все права пользователю sys_temp
GRANT ALL PRIVILEGES ON *.* TO 'sys_temp'@'localhost' WITH GRANT OPTION;
FLUSH PRIVILEGES;

-- 1.5. Список прав пользователя
SHOW GRANTS FOR 'sys_temp'@'localhost';

-- При необходимости для MySQL меняем тип аутентификации
ALTER USER 'sys_temp'@'localhost' IDENTIFIED WITH mysql_native_password BY 'password';

-- 1.6–1.7. Восстановление дампа Sakila выполняется из командной строки:
-- mysql -u root -p < sakila-schema.sql
-- mysql -u root -p sakila < sakila-data.sql

-- 1.8. Список таблиц восстановленной базы
USE sakila;
SHOW TABLES;

-- Задание 2. Первичные ключи таблиц
SELECT
    table_name,
    GROUP_CONCAT(column_name ORDER BY ordinal_position SEPARATOR ', ') AS primary_key_columns
FROM information_schema.key_column_usage
WHERE table_schema = 'sakila'
  AND constraint_name = 'PRIMARY'
GROUP BY table_name
ORDER BY table_name;

-- Задание 3* (вариант для MySQL, если права выдавались только на sakila)
-- REVOKE INSERT, UPDATE, DELETE ON sakila.* FROM 'sys_temp'@'localhost';
-- SHOW GRANTS FOR 'sys_temp'@'localhost';
