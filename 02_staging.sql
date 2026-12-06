USE pm11_v14;

CREATE TABLE stg_products (
    category TEXT,
    subcategory TEXT,
    image_path TEXT,
    name TEXT,
    manufacturer TEXT,
    description TEXT,
    composition TEXT,
    price TEXT
) ENGINE=InnoDB;

CREATE TABLE stg_sizes (
    label TEXT
) ENGINE=InnoDB;

CREATE TABLE stg_stock (
    name TEXT,
    manufacturer TEXT,
    size TEXT,
    available TEXT
) ENGINE=InnoDB;

CREATE TABLE stg_users (
    last_name TEXT,
    first_name TEXT,
    patronymic TEXT,
    login TEXT,
    role TEXT
) ENGINE=InnoDB;

CREATE TABLE stg_orders (
    order_id TEXT,
    ordered_at TEXT,
    full_name TEXT,
    category TEXT,
    name TEXT,
    manufacturer TEXT,
    size TEXT,
    quantity TEXT,
    unit_price TEXT
) ENGINE=InnoDB;