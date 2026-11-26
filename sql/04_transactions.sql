
-- =====================================================
-- Day 09: PostgreSQL and Data Modeling
-- File: 04_transactions.sql
-- Purpose: Demonstrate safe and atomic stock updates
-- =====================================================


-- -----------------------------------------------------
-- 1. STOCK IN TRANSACTION
-- Add 20 units to a product
-- -----------------------------------------------------

BEGIN;

WITH updated_item AS (
    UPDATE items
    SET quantity = quantity + 20
    WHERE sku = 'CT-REC-001'
    RETURNING item_id
)
INSERT INTO stock_movements (
    item_id,
    movement_type,
    quantity,
    remarks
)
SELECT
    item_id,
    'IN',
    20,
    'Stock received through transaction'
FROM updated_item;

COMMIT;


-- -----------------------------------------------------
-- 2. STOCK OUT TRANSACTION
-- Remove 5 units only if sufficient stock exists
-- -----------------------------------------------------

BEGIN;

WITH updated_item AS (
    UPDATE items
    SET quantity = quantity - 5
    WHERE sku = 'CT-REC-001'
      AND quantity >= 5
    RETURNING item_id
)
INSERT INTO stock_movements (
    item_id,
    movement_type,
    quantity,
    remarks
)
SELECT
    item_id,
    'OUT',
    5,
    'Stock issued through transaction'
FROM updated_item;

COMMIT;


-- -----------------------------------------------------
-- 3. SAVEPOINT EXAMPLE
-- Demonstrate partial rollback
-- -----------------------------------------------------

BEGIN;

SAVEPOINT before_price_update;

UPDATE items
SET unit_price = unit_price + 10
WHERE sku = 'CT-REC-002';

-- Undo only the price update
ROLLBACK TO SAVEPOINT before_price_update;

-- Finish the transaction
COMMIT;


-- -----------------------------------------------------
-- 4. FULL ROLLBACK EXAMPLE
-- Use this example separately when practicing
-- -----------------------------------------------------

BEGIN;

UPDATE items
SET quantity = quantity + 100
WHERE sku = 'CT-ENE-001';

-- Cancel all changes made in this transaction
ROLLBACK;
