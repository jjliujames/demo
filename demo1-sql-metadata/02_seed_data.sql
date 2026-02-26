-- Generated using Copilot
-- Prompt: "Insert realistic sample data for all tables"

INSERT INTO categories (name, description) VALUES
('Electronics', 'Consumer electronics and gadgets'),
('Home & Kitchen', 'Household items'),
('Sports', 'Sports equipment'),
('Books', 'Physical books'),
('Clothing', 'Apparel and accessories');

INSERT INTO suppliers (company_name, contact_email, country, rating) VALUES
('TechVault Inc.',    'sales@techvault.com',   'United States', 4.70),
('HomeGoods Global',  'info@homegoods.eu',     'Italy',         4.30),
('SportEdge Ltd.',    'hello@sportedge.co.jp', 'Japan',         4.50),
('PageTurner Books',  'orders@pageturner.uk',  'United Kingdom',4.80),
('ThreadCraft Co.',   'contact@threadcraft.in','India',         4.10);

INSERT INTO products (name, sku, category_id, supplier_id, unit_price) VALUES
('UltraBook Pro 15',      'ELEC-001', 1, 1, 1299.99),
('NoiseShield Headphones', 'ELEC-002', 1, 1,  249.99),
('CastIron Skillet 12"',  'HOME-001', 2, 2,   54.99),
('SmartBlend 3000',       'HOME-002', 2, 2,  149.99),
('TrailRunner X1',        'SPRT-001', 3, 3,  134.99),
('YogaMat Premium',       'SPRT-002', 3, 3,   49.99),
('Atomic Habits',         'BOOK-001', 4, 4,   18.99),
('Project Hail Mary',     'BOOK-002', 4, 4,   16.99),
('Oxford Shirt',          'CLTH-001', 5, 5,   59.99),
('WoolBlend Overcoat',    'CLTH-002', 5, 5,  199.99);

INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, last_restocked) VALUES
(1,  45, 10, '2025-12-15'),
(2,  78, 20, '2026-01-05'),
(3,   8, 15, '2025-11-25'),  -- below reorder level
(4,   5, 10, '2025-10-15'),  -- below reorder level
(5,  60, 20, '2026-01-10'),
(6,  95, 25, '2026-02-01'),
(7,   3, 10, '2025-09-20'),  -- below reorder level
(8,  42, 15, '2026-01-25'),
(9,  55, 15, '2026-01-18'),
(10,  9, 12, '2025-11-30');  -- below reorder level

INSERT INTO price_history (product_id, old_price, new_price, reason, effective_date) VALUES
(1, 1399.99, 1299.99, 'New model incoming',  '2026-01-15'),
(3,   69.99,   54.99, 'Clearance pricing',   '2026-02-01'),
(4,  179.99,  149.99, 'Competitor launched',  '2026-01-20'),
(10, 249.99,  199.99, 'End-of-season sale',   '2026-02-01');
