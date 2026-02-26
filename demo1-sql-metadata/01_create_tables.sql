-- Generated from metadata.sql using Copilot
-- Prompt: "Create all tables based on the metadata"

CREATE TABLE categories (
    category_id  SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL UNIQUE,
    description  TEXT
);

CREATE TABLE suppliers (
    supplier_id   SERIAL PRIMARY KEY,
    company_name  VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255),
    country       VARCHAR(100),
    rating        DECIMAL(3,2) CHECK (rating BETWEEN 0 AND 5)
);

CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,
    name        VARCHAR(200) NOT NULL,
    sku         VARCHAR(50) UNIQUE NOT NULL,
    category_id INT NOT NULL REFERENCES categories(category_id),
    supplier_id INT NOT NULL REFERENCES suppliers(supplier_id),
    unit_price  DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),
    is_active   BOOLEAN DEFAULT TRUE
);

CREATE TABLE inventory (
    inventory_id      SERIAL PRIMARY KEY,
    product_id        INT UNIQUE NOT NULL REFERENCES products(product_id),
    quantity_on_hand  INT NOT NULL DEFAULT 0,
    reorder_level     INT NOT NULL DEFAULT 10,
    last_restocked    TIMESTAMP
);

CREATE TABLE price_history (
    price_history_id  SERIAL PRIMARY KEY,
    product_id        INT NOT NULL REFERENCES products(product_id),
    old_price         DECIMAL(10,2) NOT NULL,
    new_price         DECIMAL(10,2) NOT NULL,
    reason            VARCHAR(255),
    effective_date    TIMESTAMP DEFAULT NOW()
);
