
-- =====================================================
-- Rollback: 001_initial_schema
-- Purpose: Remove the initial inventory schema
-- WARNING: This deletes the tables and their data.
-- =====================================================

BEGIN;

DROP TABLE IF EXISTS stock_movements;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS categories;

COMMIT;
