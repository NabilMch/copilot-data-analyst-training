---
applyTo: "**/*.sql"
description: "Standards SQL pour les requêtes analytiques"
name: "SQL Analytics Standards"
---

# Règles SQL - Data Analytics

## Formatage standard

### Structure de requête SELECT
```sql
SELECT
    t.column_one                            AS colonne_un,
    t.column_two                            AS colonne_deux,
    COALESCE(t.column_three, 0)             AS colonne_trois,
    COUNT(DISTINCT t.id)                    AS nombre_elements,
    SUM(t.amount)                           AS total_montant
FROM schema.table_name AS t
INNER JOIN schema.other_table AS ot
    ON t.foreign_key = ot.primary_key
LEFT JOIN schema.optional_table AS opt
    ON t.other_key = opt.key
WHERE
    t.status = 'active'
    AND t.created_at >= :start_date
    AND t.created_at < :end_date
GROUP BY
    t.column_one,
    t.column_two,
    t.column_three
HAVING
    COUNT(DISTINCT t.id) > 10
ORDER BY
    total_montant DESC,
    colonne_un ASC
LIMIT 100;
```

## En-tête de requête complexe

Pour toute requête de plus de 20 lignes :
```sql
-- ════════════════════════════════════════════════════════════════════════════
-- Nom         : analyse_ventes_mensuelles
-- Description : Calcule les KPIs de ventes agrégés par mois et catégorie
--
-- Paramètres  :
--   :start_date - Date de début (YYYY-MM-DD)
--   :end_date   - Date de fin (YYYY-MM-DD)
--   :region_id  - ID de la région (NULL pour toutes)
--
-- Tables utilisées :
--   - sales.orders (o)       : Commandes clients
--   - sales.order_items (oi) : Détail des lignes de commande
--   - ref.products (p)       : Référentiel produits
--   - ref.categories (c)     : Catégories de produits
--
-- Index recommandés :
--   - orders.order_date (btree)
--   - orders.region_id (btree)
--   - order_items.order_id (btree)
--
-- Dernière modification : 2024-01-15
-- Auteur : Équipe Data
-- ════════════════════════════════════════════════════════════════════════════
```

## Patterns courants

### Agrégation avec fenêtrage
```sql
-- Calcul du rang et du cumul par partition
SELECT
    c.customer_id,
    c.customer_name,
    o.order_date,
    o.total_amount,
    -- Rang dans le groupe
    ROW_NUMBER() OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date DESC
    )                                       AS rang_commande,
    -- Cumul glissant
    SUM(o.total_amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                       AS cumul_ca,
    -- Moyenne mobile 3 périodes
    AVG(o.total_amount) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    )                                       AS moyenne_mobile_3
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE
    o.status = 'completed';
```

### CTE (Common Table Expressions)
```sql
-- Utiliser les CTEs pour clarifier les requêtes complexes
WITH
-- Étape 1 : Filtrer les commandes valides
commandes_valides AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        total_amount
    FROM orders
    WHERE
        status = 'completed'
        AND order_date >= :start_date
),

-- Étape 2 : Calculer les métriques par client
metriques_clients AS (
    SELECT
        customer_id,
        COUNT(*)            AS nb_commandes,
        SUM(total_amount)   AS ca_total,
        AVG(total_amount)   AS panier_moyen,
        MIN(order_date)     AS premiere_commande,
        MAX(order_date)     AS derniere_commande
    FROM commandes_valides
    GROUP BY customer_id
),

-- Étape 3 : Classifier les clients
clients_classes AS (
    SELECT
        *,
        CASE
            WHEN nb_commandes >= 10 AND ca_total >= 1000 THEN 'VIP'
            WHEN nb_commandes >= 5 THEN 'Régulier'
            WHEN nb_commandes >= 2 THEN 'Occasionnel'
            ELSE 'Nouveau'
        END AS segment
    FROM metriques_clients
)

-- Requête finale
SELECT
    segment,
    COUNT(*)                AS nb_clients,
    SUM(ca_total)           AS ca_segment,
    AVG(panier_moyen)       AS panier_moyen_segment
FROM clients_classes
GROUP BY segment
ORDER BY ca_segment DESC;
```

### Gestion des NULL
```sql
-- Toujours gérer explicitement les NULL
SELECT
    customer_id,
    COALESCE(first_name, '')                AS prenom,
    COALESCE(last_name, 'Inconnu')          AS nom,
    COALESCE(email, phone, 'Non renseigné') AS contact,
    NULLIF(discount_rate, 0)                AS taux_remise  -- NULL si 0
FROM customers;
```

### Requête paramétrée (sécurité)
```sql
-- ✅ BON : Utiliser des paramètres nommés
SELECT *
FROM orders
WHERE
    customer_id = :customer_id
    AND order_date BETWEEN :start_date AND :end_date
    AND status = :status;

-- ❌ MAUVAIS : Jamais de concaténation !
-- SELECT * FROM orders WHERE customer_id = ' + user_input + '
```

## Anti-patterns à éviter

```sql
-- ❌ ÉVITER : SELECT *
SELECT * FROM orders;

-- ✅ PRÉFÉRER : Colonnes explicites
SELECT order_id, customer_id, order_date, total_amount
FROM orders;

-- ❌ ÉVITER : Sous-requête corrélée
SELECT
    customer_id,
    (SELECT COUNT(*) FROM orders WHERE orders.customer_id = customers.customer_id)
FROM customers;

-- ✅ PRÉFÉRER : JOIN ou sous-requête non corrélée
SELECT
    c.customer_id,
    COALESCE(o.nb_orders, 0) AS nb_orders
FROM customers AS c
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS nb_orders
    FROM orders
    GROUP BY customer_id
) AS o ON c.customer_id = o.customer_id;

-- ❌ ÉVITER : OR sur colonnes indexées différentes
SELECT * FROM orders WHERE customer_id = 1 OR product_id = 2;

-- ✅ PRÉFÉRER : UNION pour utiliser les index
SELECT * FROM orders WHERE customer_id = 1
UNION
SELECT * FROM orders WHERE product_id = 2;
```

## Performance

```sql
-- Toujours utiliser EXPLAIN ANALYZE en développement
EXPLAIN ANALYZE
SELECT ...

-- Limiter les résultats en développement
SELECT ...
LIMIT 100;

-- Utiliser EXISTS plutôt que IN pour les grandes sous-requêtes
-- ✅ Performant
SELECT * FROM customers AS c
WHERE EXISTS (
    SELECT 1 FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
```
