CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    description TEXT
);


CREATE TABLE IF NOT EXISTS suppliers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name TEXT NOT NULL UNIQUE,
    phone TEXT NOT NULL UNIQUE CHECK(length(phone) <= 14),
    address TEXT NOT NULL
);


CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    category_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    price INTEGER NOT NULL CHECK(price >= 0),
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

INSERT INTO categories (id, name, description) VALUES
(1, 'Fruits', 'Fresh fruits'),
(2, 'Vegetables', 'Clean vegetables'),
(3, 'Meat', 'Halal meat products'),
(4, 'Milk', 'Dairy products'),
(5, 'Flour', 'Grain products');


INSERT INTO suppliers (id, company_name, phone, address) VALUES
(1, 'Tashkent Fruits', '+998901234567', 'Tashkent'),
(2, 'Fergana Vegetables', '+998951234567', 'Fergana'),
(3, 'Andijan Meat', '+998881234567', 'Andijan'),
(4, 'Samarkand Milk', '+998971234567', 'Samarkand'),
(5, 'Qashqadaryo Flour', '+998751234567', 'Qarshi');


INSERT INTO products (id, name, category_id, supplier_id, price) VALUES
(1, 'Apple', 1, 1, 5000),
(2, 'Carrot', 2, 2, 3000),
(3, 'Beef', 3, 3, 45000),
(4, 'Milk', 4, 4, 7000),
(5, 'Wheat flour', 5, 5, 4500);






