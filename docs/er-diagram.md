
# CleanTech Inventory Database — ER Diagram

## Entity Relationship Diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ ITEMS : contains
    ITEMS ||--o{ STOCK_MOVEMENTS : records

    CATEGORIES {
        int category_id PK
        varchar category_name UK
        text description
        timestamptz created_at
    }

    ITEMS {
        int item_id PK
        varchar item_name
        int category_id FK
        int quantity
        numeric unit_price
        varchar sku UK
        timestamptz created_at
    }

    STOCK_MOVEMENTS {
        int movement_id PK
        int item_id FK
        varchar movement_type
        int quantity
        timestamptz movement_date
        text remarks
    }
```

## Relationships

- One category can contain many inventory items.
- Each inventory item belongs to one category.
- One inventory item can have many stock movement records.
- Each stock movement belongs to one inventory item.

## Key Constraints

- **PK:** Primary Key — uniquely identifies each record.
- **FK:** Foreign Key — connects records between tables.
- **UK:** Unique Key — prevents duplicate values.
- **CHECK:** Validates values such as non-negative stock and price.
