USE pm11_v14;

-- 1. Категории товаров
CREATE TABLE category (
    category_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    CONSTRAINT uq_category_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 2. Подкатегории товаров
CREATE TABLE subcategory (
    subcategory_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id INT UNSIGNED NOT NULL,
    name VARCHAR(150) NOT NULL,
    CONSTRAINT uq_subcategory_category_name UNIQUE (category_id, name),
    CONSTRAINT fk_subcategory_category
        FOREIGN KEY (category_id) REFERENCES category(category_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 3. Производители
CREATE TABLE manufacturer (
    manufacturer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    CONSTRAINT uq_manufacturer_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 4. Размеры
CREATE TABLE size (
    size_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    label VARCHAR(50) NOT NULL,
    CONSTRAINT uq_size_label UNIQUE (label)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 5. Товары
CREATE TABLE product (
    product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    subcategory_id INT UNSIGNED NOT NULL,
    manufacturer_id INT UNSIGNED NOT NULL,
    name VARCHAR(200) NOT NULL,
    image_path TEXT,
    description TEXT,
    composition TEXT,
    price DECIMAL(12,2) NOT NULL,
    CONSTRAINT uq_product_name_manufacturer UNIQUE (name, manufacturer_id),
    CONSTRAINT chk_product_price CHECK (price > 0),
    CONSTRAINT fk_product_subcategory
        FOREIGN KEY (subcategory_id) REFERENCES subcategory(subcategory_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_product_manufacturer
        FOREIGN KEY (manufacturer_id) REFERENCES manufacturer(manufacturer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 6. Размерные позиции и остатки
CREATE TABLE stock_item (
    item_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_id INT UNSIGNED NOT NULL,
    size_id INT UNSIGNED NOT NULL,
    available INT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT uq_stock_product_size UNIQUE (product_id, size_id),
    CONSTRAINT fk_stock_product
        FOREIGN KEY (product_id) REFERENCES product(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_stock_size
        FOREIGN KEY (size_id) REFERENCES size(size_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 7. Роли пользователей приложения
CREATE TABLE app_role (
    role_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    CONSTRAINT uq_app_role_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 8. Покупатели
CREATE TABLE customer (
    customer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_id INT UNSIGNED NOT NULL,
    login VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    patronymic VARCHAR(100) NOT NULL DEFAULT '',
    CONSTRAINT uq_customer_login UNIQUE (login),
    CONSTRAINT fk_customer_role
        FOREIGN KEY (role_id) REFERENCES app_role(role_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 9. Заказы
CREATE TABLE sales_order (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    ordered_at DATETIME NOT NULL,
    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- 10. Строки заказов
CREATE TABLE order_line (
    order_id VARCHAR(50) NOT NULL,
    item_id INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
unit_price DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (order_id, item_id),
    CONSTRAINT chk_order_line_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_line_price CHECK (unit_price > 0),
    CONSTRAINT fk_order_line_order
        FOREIGN KEY (order_id) REFERENCES sales_order(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_line_item
        FOREIGN KEY (item_id) REFERENCES stock_item(item_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;