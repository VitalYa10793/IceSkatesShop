USE pm11_v14;

-- 1. Проверка количества записей в таблицах
SELECT 'category' AS table_name, COUNT(*) AS row_count FROM category
UNION ALL
SELECT 'subcategory', COUNT(*) FROM subcategory
UNION ALL
SELECT 'manufacturer', COUNT(*) FROM manufacturer
UNION ALL
SELECT 'size', COUNT(*) FROM size
UNION ALL
SELECT 'product', COUNT(*) FROM product
UNION ALL
SELECT 'stock_item', COUNT(*) FROM stock_item
UNION ALL
SELECT 'app_role', COUNT(*) FROM app_role
UNION ALL
SELECT 'customer', COUNT(*) FROM customer
UNION ALL
SELECT 'sales_order', COUNT(*) FROM sales_order
UNION ALL
SELECT 'order_line', COUNT(*) FROM order_line;

-- 2. Проверка общего количества товара на складе
SELECT SUM(available) AS total_available
FROM stock_item;

-- 3. Проверка целостности связей заказов и товаров
SELECT COUNT(*) AS broken_links
FROM order_line AS ol
LEFT JOIN sales_order AS so
    ON so.order_id = ol.order_id
LEFT JOIN stock_item AS si
    ON si.item_id = ol.item_id
WHERE so.order_id IS NULL
   OR si.item_id IS NULL;

-- 4. Просмотр каталога
SELECT *
FROM catalog
ORDER BY name, size, item_id;

-- 5. Просмотр итогов заказов
SELECT *
FROM order_totals
ORDER BY order_id;

-- 6. Проверка количества и стоимости заказов
SELECT
    order_id,
    SUM(quantity) AS total_quantity,
    SUM(quantity * unit_price) AS order_total
FROM order_line
GROUP BY order_id
ORDER BY order_id;

-- 7. Проверка хранимой процедуры
SHOW PROCEDURE STATUS
WHERE Db = 'pm11_v14'
  AND Name = 'place_order';