-- Ask Copilot to generate these live during the demo!
-- Below are the "answers" for reference.

-- ---------------------------------------------------------------
-- QUERY 1: "Find products below reorder level with supplier info"
-- ---------------------------------------------------------------

SELECT
    p.name AS product,
    p.sku,
    i.quantity_on_hand,
    i.reorder_level,
    s.company_name AS supplier,
    s.contact_email
FROM inventory i
JOIN products p ON i.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
WHERE i.quantity_on_hand <= i.reorder_level
ORDER BY i.quantity_on_hand ASC;


-- ---------------------------------------------------------------
-- QUERY 2: "Products with recent price drops that are low stock"
-- ---------------------------------------------------------------

SELECT
    p.name,
    ph.old_price,
    ph.new_price,
    ROUND(((ph.old_price - ph.new_price) / ph.old_price) * 100, 1) AS pct_drop,
    i.quantity_on_hand,
    ph.reason
FROM price_history ph
JOIN products p ON ph.product_id = p.product_id
JOIN inventory i ON p.product_id = i.product_id
WHERE i.quantity_on_hand <= i.reorder_level
ORDER BY pct_drop DESC;


-- ---------------------------------------------------------------
-- QUERY 3: "Top suppliers by total stock value"
-- ---------------------------------------------------------------

SELECT
    s.company_name,
    s.country,
    COUNT(p.product_id) AS product_count,
    SUM(i.quantity_on_hand * p.unit_price) AS total_stock_value
FROM suppliers s
JOIN products p ON s.supplier_id = p.supplier_id
JOIN inventory i ON p.product_id = i.product_id
GROUP BY s.supplier_id, s.company_name, s.country
ORDER BY total_stock_value DESC;
