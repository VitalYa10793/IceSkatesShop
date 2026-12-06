USE pm11_v14;

-- Представление каталога
CREATE VIEW catalog AS
SELECT
    i.item_id,
    p.name,
    c.name AS category,
    sc.name AS subcategory,
    m.name AS manufacturer,
    z.label AS size,
    i.available,
    p.price,
    p.image_path
FROM stock_item i
JOIN product p USING(product_id)
JOIN subcategory sc USING(subcategory_id)
JOIN category c USING(category_id)
JOIN manufacturer m USING(manufacturer_id)
JOIN size z USING(size_id);

SELECT * FROM catalog ORDER BY name, size;

-- Итоги исторических заказов
CREATE VIEW order_totals AS
SELECT
    o.order_id,
    o.ordered_at,
    CONCAT_WS(' ', c.last_name, c.first_name,
              NULLIF(c.patronymic, '')) AS customer,
    CAST(SUM(l.quantity * l.unit_price) AS DECIMAL(14,2)) AS total
FROM sales_order o
JOIN customer c USING(customer_id)
JOIN order_line l USING(order_id)
GROUP BY
    o.order_id,
    o.ordered_at,
    c.customer_id,
    c.last_name,
    c.first_name,
    c.patronymic;

SELECT * FROM order_totals ORDER BY order_id;

-- Индекс для поиска заказов по покупателю и дате
CREATE INDEX ix_order_customer_date
ON sales_order(customer_id, ordered_at);

-- Проверка плана выполнения запроса
EXPLAIN
SELECT *
FROM sales_order
WHERE customer_id = 1
ORDER BY ordered_at;