
-- =====================================================
-- Day 09: PostgreSQL and Data Modeling
-- File: 03_sample_queries.sql
-- Purpose: List, detail, and summary views
-- =====================================================


-- -----------------------------------------------------
-- 1. LIST VIEW
-- Display all inventory items with category names
-- -----------------------------------------------------

SELECT
    items.item_id,
    items.item_name,
    items.sku,
    categories.category_name,
    items.quantity,
    items.unit_price
FROM items
INNER JOIN categories
    ON items.category_id = categories.category_id
ORDER BY items.item_name ASC;


-- -----------------------------------------------------
-- 2. DETAIL VIEW
-- Display one item using a parameterized query
-- Parameter: $1 = item_id
-- -----------------------------------------------------

SELECT
    items.item_id,
    items.item_name,
    items.sku,
    categories.category_name,
    items.quantity,
    items.unit_price,
    items.created_at
FROM items
INNER JOIN categories
    ON items.category_id = categories.category_id
WHERE items.item_id = $1;


-- -----------------------------------------------------
-- 3. ITEM MOVEMENT DETAIL
-- Display stock movement history for one item
-- Parameter: $1 = item_id
-- -----------------------------------------------------

SELECT
    stock_movements.movement_id,
    items.item_name,
    stock_movements.movement_type,
    stock_movements.quantity,
    stock_movements.movement_date,
    stock_movements.remarks
FROM stock_movements
INNER JOIN items
    ON stock_movements.item_id = items.item_id
WHERE items.item_id = $1
ORDER BY stock_movements.movement_date DESC;


-- -----------------------------------------------------
-- 4. SUMMARY VIEW
-- Show inventory totals by category
-- -----------------------------------------------------

SELECT
    categories.category_name,
    COUNT(items.item_id) AS total_items,
    COALESCE(SUM(items.quantity), 0) AS total_quantity,
    COALESCE(
        SUM(items.quantity * items.unit_price),
        0
    ) AS total_stock_value
FROM categories
LEFT JOIN items
    ON categories.category_id = items.category_id
GROUP BY categories.category_id, categories.category_name
ORDER BY categories.category_name;


-- -----------------------------------------------------
-- 5. OVERALL INVENTORY SUMMARY
-- -----------------------------------------------------

SELECT
    COUNT(*) AS total_products,
    COALESCE(SUM(quantity), 0) AS total_units,
    COALESCE(
        SUM(quantity * unit_price),
        0
    ) AS total_inventory_value
FROM items;


-- -----------------------------------------------------
-- 6. FILTERED LIST
-- Parameter: $1 = category_id
-- -----------------------------------------------------

SELECT
    items.item_id,
    items.item_name,
    items.sku,
    categories.category_name,
    items.quantity
FROM items
INNER JOIN categories
    ON items.category_id = categories.category_id
WHERE items.category_id = $1
ORDER BY items.item_name;
