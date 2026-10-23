# Inventoros Entity-Relationship Diagrams

Ang database ng Inventoros ay hinati sa limang domain para hindi maging
sobrang siksik ang isang diagram. Ang mga relationship ay batay sa foreign-key
constraints sa `database/migrations`.

## Paano basahin

- `PK` = primary key
- `FK` = foreign key
- `||` = one
- `o{` = zero or many
- Ang `?` sa field ay nangangahulugang nullable/optional
- Ang framework tables (`cache`, `jobs`, at sessions) ay hindi isinama dahil
  hindi sila bahagi ng business domain.

## Diagram files

| Bahagi | Sakop | Visual export | Editable source |
|---|---|---|---|
| 1. Organization & Admin | Tenancy, users, roles, permissions, audit | [PNG](./erd-parts/01-organization-admin.png) / [SVG](./erd-parts/01-organization-admin.svg) | [Draw.io page](./inventoros-erd-split.drawio) |
| 2. Catalog & Inventory | Products, variants, locations, warehouses, suppliers | [PNG](./erd-parts/02-catalog-inventory.png) / [SVG](./erd-parts/02-catalog-inventory.svg) | [Draw.io page](./inventoros-erd-split.drawio) |
| 3. Sales & Purchasing | Customers, orders, returns, purchase orders | [PNG](./erd-parts/03-sales-purchasing.png) / [SVG](./erd-parts/03-sales-purchasing.svg) | [Draw.io page](./inventoros-erd-split.drawio) |
| 4. Stock & Production | Batches, serials, transfers, audits, assemblies | [PNG](./erd-parts/04-stock-production.png) / [SVG](./erd-parts/04-stock-production.svg) | [Draw.io page](./inventoros-erd-split.drawio) |
| 5. System & Integrations | Plugins, webhooks, email logs, exports | [PNG](./erd-parts/05-system-integrations.png) / [SVG](./erd-parts/05-system-integrations.svg) | [Draw.io page](./inventoros-erd-split.drawio) |

The current migrations define **52 unique tables**. The split pages include
the business tables and framework/integration tables across the five domains;
the count can appear as 53 in some inventories when a generated/framework
table is counted separately.

## 1. Organization and administration

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ USERS : has
    ORGANIZATIONS ||--o{ ROLES : defines
    ORGANIZATIONS ||--o{ PERMISSION_SETS : defines
    ORGANIZATIONS ||--o{ SETTINGS : configures
    ORGANIZATIONS ||--o{ SYSTEM_SETTINGS : configures
    ORGANIZATIONS ||--o{ ACTIVITY_LOGS : records
    ORGANIZATIONS ||--o{ NOTIFICATIONS : owns
    ORGANIZATIONS ||--o{ SAVED_REPORTS : owns
    ORGANIZATIONS ||--o{ DATA_EXPORTS : requests
    USERS ||--o{ ACTIVITY_LOGS : creates
    USERS ||--o{ NOTIFICATIONS : receives
    USERS ||--o{ SAVED_REPORTS : creates
    USERS ||--o{ DATA_EXPORTS : requests
    USERS ||--o{ ROLE_USER : assigned_through
    ROLES ||--o{ ROLE_USER : includes
    ROLES ||--o{ ROLE_PERMISSION_SET : grants_through
    PERMISSION_SETS ||--o{ ROLE_PERMISSION_SET : includes

    ORGANIZATIONS {
        bigint id PK
        string name
        string slug
        string default_currency
        string timezone
    }
    USERS {
        bigint id PK
        bigint organization_id FK
        string name
        string email
    }
    ROLES {
        bigint id PK
        bigint organization_id FK
        string name
    }
    PERMISSION_SETS {
        bigint id PK
        bigint organization_id FK
        string name
    }
    SETTINGS {
        bigint id PK
        bigint organization_id FK
        string key
        json value
    }
    SYSTEM_SETTINGS {
        bigint id PK
        bigint organization_id FK
        string key
        json value
    }
    ACTIVITY_LOGS {
        bigint id PK
        bigint organization_id FK
        bigint user_id FK
        text user_agent
    }
    NOTIFICATIONS {
        uuid id PK
        bigint organization_id FK
        bigint user_id FK
        string type
    }
    SAVED_REPORTS {
        bigint id PK
        bigint organization_id FK
        bigint user_id FK
        string name
    }
    DATA_EXPORTS {
        bigint id PK
        bigint organization_id FK
        bigint user_id FK
        string status
    }
    ROLE_USER {
        bigint id PK
        bigint role_id FK
        bigint user_id FK
    }
    ROLE_PERMISSION_SET {
        bigint id PK
        bigint role_id FK
        bigint permission_set_id FK
    }
```

## 2. Catalog and inventory

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ PRODUCT_CATEGORIES : owns
    PRODUCT_CATEGORIES ||--o{ PRODUCT_CATEGORIES : contains
    ORGANIZATIONS ||--o{ PRODUCTS : owns
    PRODUCT_CATEGORIES o|--o{ PRODUCTS : classifies
    PRODUCTS ||--o{ PRODUCT_OPTIONS : has
    PRODUCTS ||--o{ PRODUCT_VARIANTS : has
    ORGANIZATIONS ||--o{ PRODUCT_LOCATIONS : owns
    WAREHOUSES o|--o{ PRODUCT_LOCATIONS : contains
    PRODUCTS ||--o{ PRODUCT_LOCATION_STOCKS : stocked
    PRODUCT_LOCATIONS ||--o{ PRODUCT_LOCATION_STOCKS : stores
    ORGANIZATIONS ||--o{ WAREHOUSES : owns
    USERS ||--o{ WAREHOUSE_USER : assigned_through
    WAREHOUSES ||--o{ WAREHOUSE_USER : grants_access
    ORGANIZATIONS ||--o{ SUPPLIERS : works_with
    PRODUCTS ||--o{ PRODUCT_SUPPLIER : sourced_through
    SUPPLIERS ||--o{ PRODUCT_SUPPLIER : supplies

    PRODUCT_CATEGORIES {
        bigint id PK
        bigint organization_id FK
        bigint parent_id FK
        string name
        string slug
    }
    PRODUCTS {
        bigint id PK
        bigint organization_id FK
        bigint category_id FK
        string sku
        string name
        decimal price
        string tracking_type
    }
    PRODUCT_OPTIONS {
        bigint id PK
        bigint product_id FK
        string name
        json values
    }
    PRODUCT_VARIANTS {
        bigint id PK
        bigint product_id FK
        string sku
        json option_values
        decimal price
    }
    PRODUCT_LOCATIONS {
        bigint id PK
        bigint organization_id FK
        bigint warehouse_id FK
        string name
        string code
    }
    PRODUCT_LOCATION_STOCKS {
        bigint id PK
        bigint product_id FK
        bigint product_location_id FK
        decimal quantity
        decimal reserved_quantity
    }
    WAREHOUSES {
        bigint id PK
        bigint organization_id FK
        string name
        string code
    }
    SUPPLIERS {
        bigint id PK
        bigint organization_id FK
        string name
        string code
    }
    PRODUCT_SUPPLIER {
        bigint id PK
        bigint product_id FK
        bigint supplier_id FK
    }
    WAREHOUSE_USER {
        bigint id PK
        bigint warehouse_id FK
        bigint user_id FK
    }
```

## 3. Sales and purchasing

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ CUSTOMERS : owns
    ORGANIZATIONS ||--o{ ORDERS : owns
    CUSTOMERS o|--o{ ORDERS : places
    WAREHOUSES o|--o{ ORDERS : fulfills
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS o|--o{ ORDER_ITEMS : sold
    PRODUCT_VARIANTS o|--o{ ORDER_ITEMS : sold_as
    ORDERS ||--o{ RETURN_ORDERS : may_have
    RETURN_ORDERS ||--|{ RETURN_ORDER_ITEMS : contains
    ORDER_ITEMS o|--o{ RETURN_ORDER_ITEMS : returned
    PRODUCTS ||--o{ RETURN_ORDER_ITEMS : restocked
    USERS o|--o{ RETURN_ORDERS : processes
    ORGANIZATIONS ||--o{ PURCHASE_ORDERS : owns
    SUPPLIERS ||--o{ PURCHASE_ORDERS : receives
    WAREHOUSES o|--o{ PURCHASE_ORDERS : delivers_to
    PURCHASE_ORDERS ||--|{ PURCHASE_ORDER_ITEMS : contains
    PRODUCTS ||--o{ PURCHASE_ORDER_ITEMS : purchased

    CUSTOMERS {
        bigint id PK
        bigint organization_id FK
        string code
        string name
        string email
    }
    ORDERS {
        bigint id PK
        bigint organization_id FK
        bigint customer_id FK
        bigint warehouse_id FK
        string order_number
        string status
        decimal total
    }
    ORDER_ITEMS {
        bigint id PK
        bigint order_id FK
        bigint product_id FK
        bigint product_variant_id FK
        decimal quantity
        decimal unit_price
    }
    RETURN_ORDERS {
        bigint id PK
        bigint order_id FK
        bigint processed_by FK
        string status
    }
    RETURN_ORDER_ITEMS {
        bigint id PK
        bigint return_order_id FK
        bigint order_item_id FK
        bigint product_id FK
        decimal quantity
    }
    PURCHASE_ORDERS {
        bigint id PK
        bigint organization_id FK
        bigint supplier_id FK
        bigint warehouse_id FK
        string purchase_order_number
        string status
    }
    PURCHASE_ORDER_ITEMS {
        bigint id PK
        bigint purchase_order_id FK
        bigint product_id FK
        decimal quantity
        decimal unit_cost
    }
```

## 4. Stock and production

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ STOCK_ADJUSTMENTS : owns
    PRODUCTS ||--o{ STOCK_ADJUSTMENTS : adjusted
    PRODUCT_VARIANTS o|--o{ STOCK_ADJUSTMENTS : variant_adjusted
    USERS ||--o{ STOCK_ADJUSTMENTS : performs
    PRODUCT_LOCATIONS o|--o{ STOCK_ADJUSTMENTS : at
    PRODUCTS ||--o{ PRODUCT_BATCHES : has
    PRODUCT_BATCHES ||--o{ PRODUCT_SERIALS : contains
    PRODUCTS ||--o{ PRODUCT_SERIALS : identifies
    ORDER_ITEMS ||--o{ ORDER_ITEM_BATCH_ALLOCATIONS : allocated
    PRODUCT_BATCHES ||--o{ ORDER_ITEM_BATCH_ALLOCATIONS : allocated
    ORGANIZATIONS ||--o{ STOCK_TRANSFERS : owns
    STOCK_TRANSFERS ||--|{ STOCK_TRANSFER_ITEMS : contains
    PRODUCTS ||--o{ STOCK_TRANSFER_ITEMS : moved
    WAREHOUSES o|--o{ STOCK_TRANSFERS : source
    WAREHOUSES o|--o{ STOCK_TRANSFERS : destination
    ORGANIZATIONS ||--o{ STOCK_AUDITS : owns
    STOCK_AUDITS ||--|{ STOCK_AUDIT_ITEMS : checks
    PRODUCTS ||--o{ STOCK_AUDIT_ITEMS : checked
    PRODUCTS ||--o{ PRODUCT_COMPONENTS : assembly
    PRODUCTS ||--o{ WORK_ORDERS : produced
    WORK_ORDERS ||--|{ WORK_ORDER_ITEMS : consumes
    PRODUCTS ||--o{ WORK_ORDER_ITEMS : component
    USERS ||--o{ WORK_ORDERS : creates
    WAREHOUSES o|--o{ WORK_ORDERS : fulfills

    STOCK_ADJUSTMENTS {
        bigint id PK
        bigint organization_id FK
        bigint product_id FK
        bigint user_id FK
        decimal quantity
        string type
    }
    PRODUCT_BATCHES {
        bigint id PK
        bigint product_id FK
        string batch_number
        date expires_at
        decimal quantity
    }
    PRODUCT_SERIALS {
        bigint id PK
        bigint product_id FK
        bigint product_batch_id FK
        bigint order_item_id FK
        string serial_number
        string status
    }
    ORDER_ITEM_BATCH_ALLOCATIONS {
        bigint id PK
        bigint order_item_id FK
        bigint product_batch_id FK
        decimal quantity
    }
    STOCK_TRANSFERS {
        bigint id PK
        bigint organization_id FK
        bigint from_location_id FK
        bigint to_location_id FK
        string status
    }
    STOCK_TRANSFER_ITEMS {
        bigint id PK
        bigint stock_transfer_id FK
        bigint product_id FK
        decimal quantity
    }
    STOCK_AUDITS {
        bigint id PK
        bigint organization_id FK
        bigint product_location_id FK
        string status
    }
    STOCK_AUDIT_ITEMS {
        bigint id PK
        bigint stock_audit_id FK
        bigint product_id FK
        decimal expected_quantity
        decimal actual_quantity
    }
    PRODUCT_COMPONENTS {
        bigint id PK
        bigint product_id FK
        bigint component_product_id FK
        decimal quantity
    }
    WORK_ORDERS {
        bigint id PK
        bigint organization_id FK
        bigint product_id FK
        bigint created_by FK
        bigint warehouse_id FK
        string status
        decimal quantity
    }
    WORK_ORDER_ITEMS {
        bigint id PK
        bigint work_order_id FK
        bigint product_id FK
        decimal quantity
    }
```

## 5. System and integrations

```mermaid
erDiagram
    ORGANIZATIONS ||--o{ PLUGINS : installs
    PLUGINS ||--o{ WEBHOOKS : registers
    WEBHOOKS ||--o{ WEBHOOK_DELIVERIES : delivers
    ORGANIZATIONS ||--o{ WEBHOOK_DELIVERIES : owns
    ORGANIZATIONS ||--o{ EMAIL_LOGS : owns
    USERS ||--o{ EMAIL_LOGS : triggers
    ORGANIZATIONS ||--o{ DATA_EXPORTS : generates
    USERS ||--o{ DATA_EXPORTS : requests

    PLUGINS {
        bigint id PK
        bigint organization_id FK
        string name
        string status
    }
    WEBHOOKS {
        bigint id PK
        bigint organization_id FK
        string event
        string url
        boolean active
    }
    WEBHOOK_DELIVERIES {
        bigint id PK
        bigint webhook_id FK
        bigint organization_id FK
        string status
        int attempts
    }
    EMAIL_LOGS {
        bigint id PK
        bigint organization_id FK
        bigint user_id FK
        string type
        string status
    }
    DATA_EXPORTS {
        bigint id PK
        bigint organization_id FK
        bigint user_id FK
        string type
        string status
    }
```

## Database reference

Para sa complete column-level SQL reference, tingnan ang
[inventoros-erd.sql](./inventoros-erd.sql). Ang SQL file ay documentation
reference lamang; ang migrations pa rin ang source of truth ng schema.
