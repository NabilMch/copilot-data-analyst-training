-- ════════════════════════════════════════════════════════════════════════════
-- SCHÉMA DE RÉFÉRENCE POUR GITHUB COPILOT
-- ════════════════════════════════════════════════════════════════════════════
--
-- ASTUCE COPILOT :
-- Gardez ce fichier ouvert dans un onglet VS Code lorsque vous travaillez
-- sur des requêtes SQL. Copilot utilisera ce contexte pour générer des
-- requêtes cohérentes avec votre schéma.
--
-- ════════════════════════════════════════════════════════════════════════════


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : regions
-- Description : Référentiel des régions géographiques
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE regions (
    region_id       SERIAL PRIMARY KEY,
    region_name     VARCHAR(100) NOT NULL,
    country         VARCHAR(100) NOT NULL,
    timezone        VARCHAR(50),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index
CREATE INDEX idx_regions_country ON regions(country);

-- Données exemple
-- | region_id | region_name      | country |
-- |-----------|------------------|---------|
-- | 1         | Île-de-France    | France  |
-- | 2         | PACA             | France  |
-- | 3         | Wallonie         | Belgique|


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : customers
-- Description : Clients de l'entreprise
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE customers (
    customer_id     SERIAL PRIMARY KEY,
    name            VARCHAR(200) NOT NULL,
    email           VARCHAR(255) UNIQUE NOT NULL,
    phone           VARCHAR(20),
    segment         VARCHAR(50),          -- 'B2B', 'B2C', 'Enterprise'
    region_id       INTEGER REFERENCES regions(region_id),
    acquisition_source VARCHAR(100),       -- 'organic', 'paid', 'referral', 'partner'
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index
CREATE INDEX idx_customers_segment ON customers(segment);
CREATE INDEX idx_customers_region ON customers(region_id);
CREATE INDEX idx_customers_created ON customers(created_at);

-- Données exemple
-- | customer_id | name           | segment | region_id |
-- |-------------|----------------|---------|-----------|
-- | 1           | Acme Corp      | B2B     | 1         |
-- | 2           | Jean Dupont    | B2C     | 2         |


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : products
-- Description : Catalogue des produits
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE products (
    product_id      SERIAL PRIMARY KEY,
    sku             VARCHAR(50) UNIQUE NOT NULL,
    name            VARCHAR(200) NOT NULL,
    description     TEXT,
    category        VARCHAR(100) NOT NULL,
    subcategory     VARCHAR(100),
    price           DECIMAL(10, 2) NOT NULL,  -- Prix de vente HT
    cost            DECIMAL(10, 2) NOT NULL,  -- Coût d'achat
    stock_quantity  INTEGER DEFAULT 0,
    is_active       BOOLEAN DEFAULT TRUE,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_active ON products(is_active);

-- Données exemple
-- | product_id | name          | category    | price  | cost  |
-- |------------|---------------|-------------|--------|-------|
-- | 1          | Widget Pro    | Electronics | 99.99  | 45.00 |
-- | 2          | Service Basic | Services    | 49.99  | 10.00 |


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : orders
-- Description : Commandes clients
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE orders (
    order_id        SERIAL PRIMARY KEY,
    order_number    VARCHAR(50) UNIQUE NOT NULL,  -- Numéro visible client
    customer_id     INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date      TIMESTAMP NOT NULL,
    status          VARCHAR(50) NOT NULL,         -- 'pending', 'completed', 'cancelled', 'refunded'
    total_amount    DECIMAL(12, 2) NOT NULL,      -- Total HT
    tax_amount      DECIMAL(12, 2) DEFAULT 0,     -- Montant TVA
    discount_amount DECIMAL(12, 2) DEFAULT 0,     -- Remise appliquée
    payment_method  VARCHAR(50),                  -- 'card', 'transfer', 'check'
    shipping_address TEXT,
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index (critiques pour la performance)
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_date_status ON orders(order_date, status);

-- Données exemple
-- | order_id | customer_id | order_date | status    | total_amount |
-- |----------|-------------|------------|-----------|--------------|
-- | 1        | 1           | 2024-01-15 | completed | 299.97       |
-- | 2        | 2           | 2024-01-16 | pending   | 49.99        |


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : order_items
-- Description : Lignes de commande (détail des produits commandés)
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE order_items (
    item_id         SERIAL PRIMARY KEY,
    order_id        INTEGER NOT NULL REFERENCES orders(order_id),
    product_id      INTEGER NOT NULL REFERENCES products(product_id),
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price      DECIMAL(10, 2) NOT NULL,      -- Prix unitaire au moment de la commande
    discount_pct    DECIMAL(5, 2) DEFAULT 0,      -- Remise en %
    line_total      DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_price * (1 - discount_pct / 100)) STORED
);

-- Index
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

-- Données exemple
-- | item_id | order_id | product_id | quantity | unit_price | line_total |
-- |---------|----------|------------|----------|------------|------------|
-- | 1       | 1        | 1          | 3        | 99.99      | 299.97     |
-- | 2       | 2        | 2          | 1        | 49.99      | 49.99      |


-- ────────────────────────────────────────────────────────────────────────────
-- TABLE : inventory_movements
-- Description : Mouvements de stock
-- ────────────────────────────────────────────────────────────────────────────
CREATE TABLE inventory_movements (
    movement_id     SERIAL PRIMARY KEY,
    product_id      INTEGER NOT NULL REFERENCES products(product_id),
    movement_type   VARCHAR(50) NOT NULL,         -- 'in', 'out', 'adjustment'
    quantity        INTEGER NOT NULL,             -- Positif ou négatif
    reference       VARCHAR(100),                 -- Référence (order_id, PO number, etc.)
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_inventory_product ON inventory_movements(product_id);
CREATE INDEX idx_inventory_date ON inventory_movements(created_at);


-- ────────────────────────────────────────────────────────────────────────────
-- VUES UTILES
-- ────────────────────────────────────────────────────────────────────────────

-- Vue : Résumé client avec métriques
CREATE OR REPLACE VIEW v_customer_summary AS
SELECT
    c.customer_id,
    c.name,
    c.segment,
    r.region_name,
    COUNT(o.order_id)                       AS total_orders,
    SUM(o.total_amount)                     AS total_revenue,
    AVG(o.total_amount)                     AS avg_order_value,
    MIN(o.order_date)                       AS first_order_date,
    MAX(o.order_date)                       AS last_order_date,
    CURRENT_DATE - MAX(o.order_date)::DATE  AS days_since_last_order
FROM customers AS c
LEFT JOIN regions AS r ON c.region_id = r.region_id
LEFT JOIN orders AS o ON c.customer_id = o.customer_id AND o.status = 'completed'
GROUP BY c.customer_id, c.name, c.segment, r.region_name;


-- Vue : Ventes journalières
CREATE OR REPLACE VIEW v_daily_sales AS
SELECT
    DATE(order_date)                        AS sale_date,
    COUNT(order_id)                         AS order_count,
    COUNT(DISTINCT customer_id)             AS unique_customers,
    SUM(total_amount)                       AS total_revenue,
    AVG(total_amount)                       AS avg_order_value
FROM orders
WHERE status = 'completed'
GROUP BY DATE(order_date);
