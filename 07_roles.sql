-- 1. Права роли чтения
GRANT SELECT
ON pm11_v14.catalog
TO pm11_reader;

GRANT SELECT
ON pm11_v14.order_totals
TO pm11_reader;


-- 2. Права роли оформления заказов
GRANT SELECT
ON pm11_v14.catalog
TO pm11_order;

GRANT SELECT
ON pm11_v14.order_totals
TO pm11_order;

GRANT EXECUTE
ON PROCEDURE pm11_v14.place_order
TO pm11_order;


-- 3. Права роли эксплуатации
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES
ON pm11_v14.*
TO pm11_operator;

GRANT UPDATE (available)
ON pm11_v14.stock_item
TO pm11_operator;

GRANT UPDATE (price)
ON pm11_v14.product
TO pm11_operator;


-- 4. Проверка выданных прав
SHOW GRANTS FOR pm11_reader;

SHOW GRANTS FOR pm11_order;

SHOW GRANTS FOR pm11_operator;


-- =====================================================
-- Личные учётные записи создаются отдельно в phpMyAdmin.
-- Пароли не записываются в SQL-файл.
--
-- Учебные пользователи:
-- reader_user@localhost
-- order_user@localhost
-- operator_user@localhost
--
-- Пример назначения роли:
-- GRANT pm11_reader TO 'reader_user'@'localhost';
-- SET DEFAULT ROLE pm11_reader
-- FOR 'reader_user'@'localhost';
--
-- Аналогично назначаются роли оформления
-- и эксплуатации.
