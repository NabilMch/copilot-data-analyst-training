-- ════════════════════════════════════════════════════════════════════════════
-- EXEMPLES DE REQUÊTES ANALYTIQUES POUR DATA ANALYSTS
-- Utilisation avec GitHub Copilot
-- ════════════════════════════════════════════════════════════════════════════

-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║ SCHÉMA DE RÉFÉRENCE (pour le contexte Copilot)                           ║
-- ║                                                                          ║
-- ║ Tables disponibles :                                                      ║
-- ║   • customers (customer_id, name, email, segment, region_id, created_at) ║
-- ║   • orders (order_id, customer_id, total_amount, status, order_date)     ║
-- ║   • order_items (item_id, order_id, product_id, quantity, unit_price)    ║
-- ║   • products (product_id, name, category, price, cost)                   ║
-- ║   • regions (region_id, region_name, country)                            ║
-- ╚══════════════════════════════════════════════════════════════════════════╝


-- ════════════════════════════════════════════════════════════════════════════
-- PATTERN 1 : Agrégation simple avec filtre
-- ════════════════════════════════════════════════════════════════════════════

-- Chiffre d'affaires par région sur les 12 derniers mois
SELECT
    r.region_name                           AS region,
    COUNT(DISTINCT o.order_id)              AS nombre_commandes,
    COUNT(DISTINCT o.customer_id)           AS clients_actifs,
    SUM(o.total_amount)                     AS chiffre_affaires,
    AVG(o.total_amount)                     AS panier_moyen,
    SUM(o.total_amount) / COUNT(DISTINCT o.customer_id)
                                            AS ca_par_client
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN regions AS r
    ON c.region_id = r.region_id
WHERE
    o.status = 'completed'
    AND o.order_date >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY
    r.region_name
ORDER BY
    chiffre_affaires DESC;


-- ════════════════════════════════════════════════════════════════════════════
-- PATTERN 2 : CTE avec calculs intermédiaires
-- ════════════════════════════════════════════════════════════════════════════

-- Analyse RFM (Recency, Frequency, Monetary) des clients
WITH
-- Étape 1 : Calcul des métriques par client
metriques_clients AS (
    SELECT
        c.customer_id,
        c.name                              AS client_name,
        c.segment                           AS segment_actuel,
        MAX(o.order_date)                   AS derniere_commande,
        COUNT(o.order_id)                   AS frequence,
        SUM(o.total_amount)                 AS montant_total,
        AVG(o.total_amount)                 AS panier_moyen
    FROM customers AS c
    LEFT JOIN orders AS o
        ON c.customer_id = o.customer_id
        AND o.status = 'completed'
    GROUP BY
        c.customer_id, c.name, c.segment
),

-- Étape 2 : Calcul des scores RFM (quintiles)
scores_rfm AS (
    SELECT
        *,
        -- Recency: 5 = récent, 1 = ancien
        NTILE(5) OVER (ORDER BY derniere_commande DESC NULLS LAST)
                                            AS score_recence,
        -- Frequency: 5 = fréquent
        NTILE(5) OVER (ORDER BY frequence)  AS score_frequence,
        -- Monetary: 5 = gros acheteur
        NTILE(5) OVER (ORDER BY montant_total)
                                            AS score_monetaire
    FROM metriques_clients
    WHERE frequence > 0  -- Exclure les clients sans commande
),

-- Étape 3 : Segmentation basée sur les scores
segmentation AS (
    SELECT
        *,
        score_recence + score_frequence + score_monetaire
                                            AS score_total,
        CASE
            WHEN score_recence >= 4 AND score_frequence >= 4 AND score_monetaire >= 4
                THEN 'Champions'
            WHEN score_recence >= 4 AND score_frequence >= 3
                THEN 'Clients fidèles'
            WHEN score_recence >= 4 AND score_frequence <= 2
                THEN 'Nouveaux clients prometteurs'
            WHEN score_recence <= 2 AND score_frequence >= 4
                THEN 'À risque - fidèles dormants'
            WHEN score_recence <= 2 AND score_monetaire >= 4
                THEN 'À risque - gros clients dormants'
            WHEN score_recence <= 2 AND score_frequence <= 2
                THEN 'Perdus'
            ELSE 'Autres'
        END                                 AS segment_rfm
    FROM scores_rfm
)

-- Résultat final
SELECT
    segment_rfm,
    COUNT(*)                                AS nombre_clients,
    ROUND(AVG(montant_total), 2)            AS ca_moyen,
    ROUND(AVG(frequence), 1)                AS frequence_moyenne,
    ROUND(AVG(score_total), 1)              AS score_moyen
FROM segmentation
GROUP BY segment_rfm
ORDER BY score_moyen DESC;


-- ════════════════════════════════════════════════════════════════════════════
-- PATTERN 3 : Fonctions de fenêtrage (Window Functions)
-- ════════════════════════════════════════════════════════════════════════════

-- Évolution du CA avec comparaison période précédente
WITH ventes_mensuelles AS (
    SELECT
        DATE_TRUNC('month', order_date)     AS mois,
        SUM(total_amount)                   AS ca_mensuel,
        COUNT(DISTINCT customer_id)         AS clients_uniques,
        COUNT(order_id)                     AS nb_commandes
    FROM orders
    WHERE status = 'completed'
    GROUP BY DATE_TRUNC('month', order_date)
)

SELECT
    mois,
    ca_mensuel,
    clients_uniques,
    nb_commandes,

    -- Valeur du mois précédent
    LAG(ca_mensuel, 1) OVER (ORDER BY mois)
                                            AS ca_mois_precedent,

    -- Variation vs mois précédent (%)
    ROUND(
        (ca_mensuel - LAG(ca_mensuel, 1) OVER (ORDER BY mois))
        / NULLIF(LAG(ca_mensuel, 1) OVER (ORDER BY mois), 0) * 100,
        2
    )                                       AS variation_pct,

    -- Cumul annuel glissant
    SUM(ca_mensuel) OVER (
        ORDER BY mois
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
    )                                       AS ca_12_mois_glissants,

    -- Moyenne mobile 3 mois
    ROUND(
        AVG(ca_mensuel) OVER (
            ORDER BY mois
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    )                                       AS moyenne_mobile_3m,

    -- Rang du mois dans l'année
    ROW_NUMBER() OVER (
        PARTITION BY DATE_TRUNC('year', mois)
        ORDER BY ca_mensuel DESC
    )                                       AS rang_dans_annee

FROM ventes_mensuelles
ORDER BY mois DESC
LIMIT 24;


-- ════════════════════════════════════════════════════════════════════════════
-- PATTERN 4 : Analyse de cohorte
-- ════════════════════════════════════════════════════════════════════════════

-- Rétention des clients par cohorte d'acquisition
WITH
-- Cohorte d'acquisition (mois de première commande)
cohortes AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', MIN(order_date))
                                            AS cohorte_mois
    FROM orders
    WHERE status = 'completed'
    GROUP BY customer_id
),

-- Activité mensuelle par client
activite AS (
    SELECT DISTINCT
        o.customer_id,
        c.cohorte_mois,
        DATE_TRUNC('month', o.order_date)   AS mois_activite
    FROM orders AS o
    INNER JOIN cohortes AS c
        ON o.customer_id = c.customer_id
    WHERE o.status = 'completed'
),

-- Calcul de la période depuis l'acquisition
retention AS (
    SELECT
        cohorte_mois,
        mois_activite,
        EXTRACT(YEAR FROM AGE(mois_activite, cohorte_mois)) * 12 +
        EXTRACT(MONTH FROM AGE(mois_activite, cohorte_mois))
                                            AS mois_depuis_acquisition,
        COUNT(DISTINCT customer_id)         AS clients_actifs
    FROM activite
    GROUP BY cohorte_mois, mois_activite
),

-- Taille de chaque cohorte
taille_cohortes AS (
    SELECT
        cohorte_mois,
        COUNT(DISTINCT customer_id)         AS taille_cohorte
    FROM cohortes
    GROUP BY cohorte_mois
)

SELECT
    r.cohorte_mois,
    t.taille_cohorte,
    r.mois_depuis_acquisition,
    r.clients_actifs,
    ROUND(r.clients_actifs::DECIMAL / t.taille_cohorte * 100, 1)
                                            AS taux_retention_pct
FROM retention AS r
INNER JOIN taille_cohortes AS t
    ON r.cohorte_mois = t.cohorte_mois
WHERE
    r.mois_depuis_acquisition <= 12  -- Première année seulement
ORDER BY
    r.cohorte_mois,
    r.mois_depuis_acquisition;


-- ════════════════════════════════════════════════════════════════════════════
-- PATTERN 5 : Requête paramétrée (pour Python/SQLAlchemy)
-- ════════════════════════════════════════════════════════════════════════════

-- Exemple de requête avec paramètres nommés
-- À utiliser avec : pd.read_sql(query, conn, params={...})

-- Analyse des ventes par catégorie avec filtres dynamiques
SELECT
    p.category                              AS categorie,
    COUNT(DISTINCT oi.order_id)             AS nb_commandes,
    SUM(oi.quantity)                        AS quantite_vendue,
    SUM(oi.quantity * oi.unit_price)        AS ca_brut,
    SUM(oi.quantity * (oi.unit_price - p.cost))
                                            AS marge_brute,
    ROUND(
        SUM(oi.quantity * (oi.unit_price - p.cost)) /
        NULLIF(SUM(oi.quantity * oi.unit_price), 0) * 100,
        2
    )                                       AS taux_marge_pct
FROM order_items AS oi
INNER JOIN orders AS o
    ON oi.order_id = o.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE
    o.status = 'completed'
    AND o.order_date BETWEEN :start_date AND :end_date
    AND (:region_id IS NULL OR c.region_id = :region_id)
    AND (:category IS NULL OR p.category = :category)
GROUP BY
    p.category
HAVING
    SUM(oi.quantity * oi.unit_price) >= :min_revenue
ORDER BY
    ca_brut DESC;


-- ════════════════════════════════════════════════════════════════════════════
-- ZONE D'EXERCICE COPILOT
-- Décommentez les descriptions et laissez Copilot générer les requêtes
-- ════════════════════════════════════════════════════════════════════════════

-- Exercice 1 : Top 10 des produits les plus vendus avec leur catégorie
-- et le pourcentage du CA qu'ils représentent


-- Exercice 2 : Clients qui ont commandé chaque mois pendant les 6 derniers mois
-- (clients "réguliers")


-- Exercice 3 : Produits dont les ventes sont en baisse vs le mois précédent
-- avec le montant de la baisse
