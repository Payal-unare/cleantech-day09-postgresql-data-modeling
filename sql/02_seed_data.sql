
-- =====================================================
-- Day 09: PostgreSQL and Data Modeling
-- File: 02_seed_data.sql
-- Purpose: Insert sample inventory data
-- =====================================================

-- Insert categories
INSERT INTO categories (category_name, description)
VALUES
    ('Recycling', 'Items used for recycling and waste management'),
    ('Energy', 'Energy saving and renewable energy products'),
    ('Cleaning', 'Eco-friendly cleaning products')
ON CONFLICT (category_name) DO NOTHING;


-- Insert inventory items
INSERT INTO items (
    item_name,
    category_id,
    quantity,
    unit_price,
    sku
)
SELECT
    sample.item_name,
    categories.category_id,
    sample.quantity,
    sample.unit_price,
    sample.sku
FROM (
    VALUES
        ('Reusable Glass Bottle', 'Recycling', 120, 150.00, 'CT-REC-001'),
        ('Recycled Paper Bag', 'Recycling', 250,  20.00, 'CT-REC-002'),
        ('Solar LED Lamp', 'Energy',  75, 450.00, 'CT-ENE-001'),
        ('Energy Saving Bulb', 'Energy', 180, 120.00, 'CT-ENE-002'),
        ('Natural Floor Cleaner', 'Cleaning',  60, 199.00, 'CT-CLN-001'),
        ('Bamboo Cleaning Brush', 'Cleaning',  90,  85.00, 'CT-CLN-002')
) AS sample(item_name, category_name, quantity, unit_price, sku)
JOIN categories
    ON categories.category_name = sample.category_name
ON CONFLICT (sku) DO NOTHING;


-- Insert sample stock movement history
INSERT INTO stock_movements (
    item_id,
    movement_type,
    quantity,
    remarks
)
SELECT
    items.item_id,
    sample.movement_type,
    sample.quantity,
    sample.remarks
FROM (
    VALUES
        ('CT-REC-001', 'IN',  50, 'Initial stock received'),
        ('CT-REC-001', 'OUT', 10, 'Items issued to department'),
        ('CT-REC-002', 'IN', 100, 'New recycled bags received'),
        ('CT-ENE-001', 'IN',  25, 'Solar lamps received'),
        ('CT-ENE-002', 'OUT', 20, 'Bulbs distributed'),
        ('CT-CLN-001', 'IN',  30, 'Cleaning products received')
) AS sample(sku, movement_type, quantity, remarks)
JOIN items
    ON items.sku = sample.sku;
