
# CleanTech Inventory Database

## Day 09 — PostgreSQL and Data Modeling

A relational database project designed to manage inventory items, product categories, and stock movement records using PostgreSQL.

## Project Objective

The objective of this project is to design relational data and query it safely.

This project demonstrates:

- Relational database design
- Tables and relationships
- Primary and foreign keys
- Constraints and indexes
- SQL joins
- Aggregate queries
- Transactions
- Parameterized queries
- Database migrations

## Technology

- PostgreSQL
- SQL
- Mermaid ER Diagram

## Database Structure

The database contains three tables.

### 1. categories

Stores inventory category information.

### 2. items

Stores inventory products, their category, quantity, price, and SKU.

### 3. stock_movements

Maintains a record of stock received and stock issued.

## Relationships

- One category can contain multiple items.
- Each item belongs to one category.
- One item can have multiple stock movement records.

## Project Structure

```text
day-09-postgresql-data-modeling/
│
├── docs/
│   └── er-diagram.md
│
├── migrations/
│   ├── 001_initial_schema.sql
│   └── 001_rollback.sql
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_sample_queries.sql
│   └── 04_transactions.sql
│
└── README.md
```

## SQL Features Demonstrated

| Feature | Purpose |
|---|---|
| Primary Key | Uniquely identifies each record |
| Foreign Key | Establishes relationships |
| Constraints | Maintains data integrity |
| Indexes | Improves query performance |
| INNER JOIN | Retrieves matching related records |
| LEFT JOIN | Includes categories without items |
| Aggregate Functions | Calculates totals and summaries |
| Transactions | Groups database operations safely |
| Parameterized Queries | Helps prevent SQL injection |
| Migrations | Tracks database structure changes |

## Setup and Execution

1. Install PostgreSQL.
2. Create a database named `cleantech_inventory`.
3. Execute `sql/01_schema.sql`.
4. Execute `sql/02_seed_data.sql`.
5. Execute queries from `sql/03_sample_queries.sql`.
6. Practice transactions using `sql/04_transactions.sql`.

## Sample Query Views

- Inventory List View
- Item Detail View
- Stock Movement Detail
- Category-wise Inventory Summary
- Overall Inventory Summary

## Migration

The initial migration is available in:

`migrations/001_initial_schema.sql`

The rollback script is available in:

`migrations/001_rollback.sql`

**Warning:** The rollback script removes the database tables and their data.

## Learning Outcome

Designed a relational database schema and prepared SQL queries for list, detail, and summary views while applying safe database practices.

## Submission Deliverables

- ER Diagram
- Schema SQL
- Sample Queries
- Transaction Examples
- Migration and Rollback Scripts
- Project README
