-- ============================================================
-- ECOMMERCE DATABASE METADATA
-- ============================================================
-- Describe the schema here. Copilot uses this as context
-- to generate DDL, seed data, and queries.
-- ============================================================

-- DATABASE: ecommerce_db  (PostgreSQL 16)

-- TABLE: categories
--   category_id  SERIAL PRIMARY KEY
--   name         VARCHAR(100) NOT NULL UNIQUE
--   description  TEXT

-- TABLE: suppliers
--   supplier_id   SERIAL PRIMARY KEY
--   company_name  VARCHAR(200) NOT NULL
--   contact_email VARCHAR(255)
--   country       VARCHAR(100)
--   rating        DECIMAL(3,2) CHECK (0-5)

-- TABLE: products
--   product_id   SERIAL PRIMARY KEY
--   name         VARCHAR(200) NOT NULL
--   sku          VARCHAR(50) UNIQUE NOT NULL
--   category_id  INT FK → categories
--   supplier_id  INT FK → suppliers
--   unit_price   DECIMAL(10,2) NOT NULL
--   is_active    BOOLEAN DEFAULT TRUE

-- TABLE: inventory
--   inventory_id      SERIAL PRIMARY KEY
--   product_id        INT UNIQUE FK → products
--   quantity_on_hand  INT DEFAULT 0
--   reorder_level     INT DEFAULT 10
--   last_restocked    TIMESTAMP

-- TABLE: price_history
--   price_history_id  SERIAL PRIMARY KEY
--   product_id        INT FK → products
--   old_price         DECIMAL(10,2)
--   new_price         DECIMAL(10,2)
--   reason            VARCHAR(255)
--   effective_date    TIMESTAMP DEFAULT NOW()
