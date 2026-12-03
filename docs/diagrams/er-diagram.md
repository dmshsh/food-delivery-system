# ER diagram

13 tables in PostgreSQL (plus `schema_migrations`, the migration log). Green: ordering; orange: security.
Source of truth: [`src/api/sql/migrations`](../../src/api/sql/migrations).

![ER diagram](er-diagram.png)

Graphviz source: [er-diagram.dot](er-diagram.dot). The same model in Mermaid (GitHub draws it):

```mermaid
erDiagram
    users ||--o| customers : "1 : 0..1"
    customers ||--o{ orders : "1 : N"
    orders ||--o{ order_items : "1 : N"
    menu_items ||--o{ order_items : "1 : N"
    orders ||--o| payment_attempts : "1 : 0..1"
    orders ||--o{ order_events : "1 : N"
    users ||--o{ order_events : "1 : N"
    customers ||--o{ bonus_transactions : "1 : N"
    orders ||--o{ bonus_transactions : "1 : N"
    orders ||--o| order_feedback : "1 : 0..1"
    customers ||--o{ order_feedback : "1 : N"
    users |o--o{ order_feedback : "replies"
    users ||--o{ security_events : "1 : N"
    users ||--o{ password_resets : "1 : N"
    users |o--o{ blocked_ips : "blocks"
    users {
        string id PK
        string email UK
        string password_hash
        string full_name
        string role
        string preferred_language
        string token_version
    }
    customers {
        string id PK
        string user_id FK
        string phone UK
        string address
        string bonus_points
    }
    menu_items {
        string id PK
        string name UK
        string category
        string price_tiyn
        string calories_kcal
        string tags
    }
    orders {
        string id PK
        string customer_id FK
        string attempt_id
        string status
        string delivery_address
        string is_group
        string confirmation_code
    }
    order_items {
        string order_id PK, FK
        string item_id PK, FK
        string participant PK
        string quantity
        string unit_price_tiyn
    }
    payment_attempts {
        string id PK
        string order_id FK
        string outcome
        string amount_tiyn
    }
    order_events {
        string id PK
        string order_id FK
        string actor_user_id FK
        string from_status
        string to_status
    }
    bonus_transactions {
        string id PK
        string customer_id FK
        string order_id FK
        string kind
        string points
        string balance_after
    }
    order_feedback {
        string id PK
        string order_id FK
        string customer_id FK
        string rating
        string comment
        string replied_by FK
    }
    security_events {
        string id PK
        string user_id FK
        string kind
        string ip
        string severity
    }
    password_resets {
        string id PK
        string user_id FK
        string token_hash
        string expires_at
        string used_at
    }
    blocked_ips {
        string ip PK
        string blocked_by FK
        string failures
        string blocked_until
    }
    login_attempts {
        string id PK
        string email
        string ip
        string success
    }
```

Notes:

- `order_items` has a composite key `(order_id, item_id, participant)`: in a group order the same dish for
  two people is two rows.
- `payment_attempts.order_id` is unique: one payment per order.
- `customers.user_id` is unique: a customer profile belongs to one user account.
