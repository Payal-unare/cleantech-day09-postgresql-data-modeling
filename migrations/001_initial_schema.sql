
-- =====================================================
-- Migration: 001_initial_schema
-- Purpose: Create initial CleanTech inventory schema
-- =====================================================

BEGIN;

CREATE TABLE IF NOT EXISTS categories (
    category_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS items (
    item_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    item_name VARCHAR(150) NOT NULL,
    category_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0,
    unit_price NUMERIC(10, 2) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_items_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_items_quantity
        CHECK (quantity >= 0),

    CONSTRAINT chk_items_unit_price
        CHECK (unit_price >= 0)
);

CREATE TABLE IF NOT EXISTS stock_movements (
    movement_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    item_id INTEGER NOT NULL,
    movement_type VARCHAR(10) NOT NULL,
    quantity INTEGER NOT NULL,
    movement_date TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT,

    CONSTRAINT fk_stock_movements_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_movement_type
        CHECK (movement_type IN ('IN', 'OUT')),

    CONSTRAINT chk_movement_quantity
        CHECK (quantity > 0)
);

CREATE INDEX IF NOT EXISTS idx_items_category_id
    ON items(category_id);

CREATE INDEX IF NOT EXISTS idx_items_item_name
    ON items(item_name);

CREATE INDEX IF NOT EXISTS idx_stock_movements_item_id
    ON stock_movements(item_id);

CREATE INDEX IF NOT EXISTS idx_stock_movements_date
    ON stock_movements(movement_date);

COMMIT;
