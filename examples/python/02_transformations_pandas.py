"""
Exemples de transformations Pandas pour Data Analysts.

Ce module contient des patterns courants de transformation de données
avec des commentaires pour guider Copilot.
"""

import pandas as pd
import numpy as np
from typing import List, Optional, Dict, Any, Callable
from datetime import datetime, timedelta
import logging

logger = logging.getLogger(__name__)


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 1 : Nettoyage de données
# ════════════════════════════════════════════════════════════════════════════

def clean_dataframe(
    df: pd.DataFrame,
    *,
    drop_duplicates_on: Optional[List[str]] = None,
    fillna_rules: Optional[Dict[str, Any]] = None,
    drop_na_columns: Optional[List[str]] = None,
    column_types: Optional[Dict[str, str]] = None
) -> pd.DataFrame:
    """
    Nettoie un DataFrame selon les règles spécifiées.

    Args:
        df: DataFrame source
        drop_duplicates_on: Colonnes pour la déduplication
        fillna_rules: Dict {colonne: valeur} pour remplir les NA
        drop_na_columns: Colonnes où supprimer les lignes avec NA
        column_types: Dict {colonne: type} pour conversion

    Returns:
        DataFrame nettoyé

    Example:
        >>> df = pd.DataFrame({'a': [1, 1, None], 'b': ['x', 'x', 'y']})
        >>> clean = clean_dataframe(
        ...     df,
        ...     drop_duplicates_on=['a', 'b'],
        ...     fillna_rules={'a': 0}
        ... )
    """
    result = df.copy()
    initial_rows = len(result)

    # Suppression des doublons
    if drop_duplicates_on:
        result = result.drop_duplicates(subset=drop_duplicates_on)
        logger.info(f"Doublons supprimés: {initial_rows - len(result)} lignes")

    # Remplissage des valeurs manquantes
    if fillna_rules:
        for col, value in fillna_rules.items():
            if col in result.columns:
                na_count = result[col].isna().sum()
                result[col] = result[col].fillna(value)
                logger.info(f"Colonne '{col}': {na_count} NA remplacés par {value}")

    # Suppression des lignes avec NA sur colonnes critiques
    if drop_na_columns:
        before = len(result)
        result = result.dropna(subset=drop_na_columns)
        logger.info(f"Lignes avec NA supprimées: {before - len(result)}")

    # Conversion des types
    if column_types:
        for col, dtype in column_types.items():
            if col in result.columns:
                try:
                    result[col] = result[col].astype(dtype)
                    logger.info(f"Colonne '{col}' convertie en {dtype}")
                except (ValueError, TypeError) as e:
                    logger.warning(f"Impossible de convertir '{col}' en {dtype}: {e}")

    logger.info(f"Nettoyage terminé: {initial_rows} → {len(result)} lignes")
    return result


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 2 : Agrégation et métriques
# ════════════════════════════════════════════════════════════════════════════

def calculate_metrics(
    df: pd.DataFrame,
    group_by: List[str],
    metrics: Dict[str, tuple]
) -> pd.DataFrame:
    """
    Calcule des métriques agrégées par groupe.

    Args:
        df: DataFrame source
        group_by: Colonnes de regroupement
        metrics: Dict {nom_métrique: (colonne, fonction)}
                 fonctions: 'sum', 'mean', 'count', 'min', 'max', 'nunique'

    Returns:
        DataFrame avec les métriques calculées

    Example:
        >>> df = pd.DataFrame({
        ...     'region': ['A', 'A', 'B'],
        ...     'sales': [100, 200, 150],
        ...     'orders': [1, 2, 1]
        ... })
        >>> metrics = calculate_metrics(
        ...     df,
        ...     group_by=['region'],
        ...     metrics={
        ...         'total_sales': ('sales', 'sum'),
        ...         'avg_sales': ('sales', 'mean'),
        ...         'order_count': ('orders', 'sum')
        ...     }
        ... )
    """
    # Validation
    missing_cols = set(group_by) - set(df.columns)
    if missing_cols:
        raise ValueError(f"Colonnes de groupement manquantes: {missing_cols}")

    # Construction du dictionnaire d'agrégation
    agg_dict = {}
    for metric_name, (column, func) in metrics.items():
        if column not in df.columns:
            logger.warning(f"Colonne '{column}' non trouvée, métrique '{metric_name}' ignorée")
            continue
        agg_dict[metric_name] = pd.NamedAgg(column=column, aggfunc=func)

    # Agrégation
    result = (
        df
        .groupby(group_by, as_index=False)
        .agg(**agg_dict)
    )

    return result


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 3 : Transformation de dates
# ════════════════════════════════════════════════════════════════════════════

def enrich_date_columns(
    df: pd.DataFrame,
    date_column: str,
    prefix: Optional[str] = None
) -> pd.DataFrame:
    """
    Enrichit un DataFrame avec des colonnes dérivées d'une date.

    Args:
        df: DataFrame source
        date_column: Nom de la colonne date (doit être datetime)
        prefix: Préfixe pour les nouvelles colonnes (défaut: nom de la colonne)

    Returns:
        DataFrame enrichi avec: année, trimestre, mois, semaine, jour_semaine,
        est_weekend, jour_annee

    Example:
        >>> df = pd.DataFrame({'date': pd.to_datetime(['2024-01-15', '2024-06-20'])})
        >>> enriched = enrich_date_columns(df, 'date')
        >>> 'date_annee' in enriched.columns
        True
    """
    result = df.copy()

    # Conversion si nécessaire
    if not pd.api.types.is_datetime64_any_dtype(result[date_column]):
        result[date_column] = pd.to_datetime(result[date_column])

    prefix = prefix or date_column
    dt_accessor = result[date_column].dt

    # Enrichissement
    result = result.assign(**{
        f'{prefix}_annee': dt_accessor.year,
        f'{prefix}_trimestre': dt_accessor.quarter,
        f'{prefix}_mois': dt_accessor.month,
        f'{prefix}_mois_nom': dt_accessor.month_name(),
        f'{prefix}_semaine': dt_accessor.isocalendar().week,
        f'{prefix}_jour': dt_accessor.day,
        f'{prefix}_jour_semaine': dt_accessor.day_name(),
        f'{prefix}_jour_semaine_num': dt_accessor.dayofweek,
        f'{prefix}_est_weekend': dt_accessor.dayofweek >= 5,
        f'{prefix}_jour_annee': dt_accessor.dayofyear
    })

    return result


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 4 : Fenêtrage et calculs glissants
# ════════════════════════════════════════════════════════════════════════════

def add_rolling_metrics(
    df: pd.DataFrame,
    value_column: str,
    date_column: str,
    partition_columns: Optional[List[str]] = None,
    windows: List[int] = [7, 30]
) -> pd.DataFrame:
    """
    Ajoute des métriques glissantes (rolling) à un DataFrame.

    Args:
        df: DataFrame source (doit être trié par date)
        value_column: Colonne numérique pour les calculs
        date_column: Colonne de date pour le tri
        partition_columns: Colonnes de partition (optionnel)
        windows: Liste des tailles de fenêtres (en nombre de lignes)

    Returns:
        DataFrame avec colonnes rolling_mean_N et rolling_sum_N

    Example:
        >>> df = pd.DataFrame({
        ...     'date': pd.date_range('2024-01-01', periods=30),
        ...     'sales': np.random.randint(100, 500, 30)
        ... })
        >>> result = add_rolling_metrics(df, 'sales', 'date', windows=[7])
    """
    # Tri par date
    result = df.sort_values(date_column).copy()

    for window in windows:
        if partition_columns:
            # Calcul par groupe
            grouped = result.groupby(partition_columns)[value_column]
            result[f'{value_column}_rolling_mean_{window}'] = grouped.transform(
                lambda x: x.rolling(window, min_periods=1).mean()
            )
            result[f'{value_column}_rolling_sum_{window}'] = grouped.transform(
                lambda x: x.rolling(window, min_periods=1).sum()
            )
        else:
            # Calcul global
            result[f'{value_column}_rolling_mean_{window}'] = (
                result[value_column].rolling(window, min_periods=1).mean()
            )
            result[f'{value_column}_rolling_sum_{window}'] = (
                result[value_column].rolling(window, min_periods=1).sum()
            )

    return result


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 5 : Segmentation / Binning
# ════════════════════════════════════════════════════════════════════════════

def create_segments(
    df: pd.DataFrame,
    column: str,
    bins: List[float],
    labels: List[str],
    segment_column_name: Optional[str] = None
) -> pd.DataFrame:
    """
    Crée une colonne de segmentation basée sur des intervalles.

    Args:
        df: DataFrame source
        column: Colonne numérique à segmenter
        bins: Liste des bornes d'intervalles (N+1 valeurs pour N segments)
        labels: Noms des segments (N valeurs)
        segment_column_name: Nom de la colonne résultat

    Returns:
        DataFrame avec la colonne de segmentation

    Example:
        >>> df = pd.DataFrame({'revenue': [50, 150, 500, 1500, 5000]})
        >>> df = create_segments(
        ...     df,
        ...     column='revenue',
        ...     bins=[0, 100, 500, 1000, float('inf')],
        ...     labels=['Bronze', 'Silver', 'Gold', 'Platinum']
        ... )
    """
    result = df.copy()
    output_col = segment_column_name or f'{column}_segment'

    result[output_col] = pd.cut(
        result[column],
        bins=bins,
        labels=labels,
        include_lowest=True
    )

    # Log de la distribution
    distribution = result[output_col].value_counts()
    logger.info(f"Distribution des segments:\n{distribution}")

    return result


# ════════════════════════════════════════════════════════════════════════════
# PATTERN 6 : Pipeline de transformation complet
# ════════════════════════════════════════════════════════════════════════════

def build_analytics_pipeline(
    df: pd.DataFrame,
    transformations: List[Callable[[pd.DataFrame], pd.DataFrame]]
) -> pd.DataFrame:
    """
    Applique une série de transformations en pipeline.

    Args:
        df: DataFrame source
        transformations: Liste de fonctions de transformation

    Returns:
        DataFrame transformé

    Example:
        >>> pipeline = build_analytics_pipeline(
        ...     raw_df,
        ...     transformations=[
        ...         lambda df: clean_dataframe(df, drop_duplicates_on=['id']),
        ...         lambda df: enrich_date_columns(df, 'order_date'),
        ...         lambda df: df.query("total > 0")
        ...     ]
        ... )
    """
    result = df.copy()

    for i, transform in enumerate(transformations, 1):
        before_rows = len(result)
        try:
            result = transform(result)
            after_rows = len(result)
            logger.info(f"Étape {i}: {before_rows} → {after_rows} lignes")
        except Exception as e:
            logger.error(f"Erreur à l'étape {i}: {e}")
            raise

    logger.info(f"Pipeline terminé: {len(df)} → {len(result)} lignes")
    return result


# ════════════════════════════════════════════════════════════════════════════
# ZONE D'EXERCICE COPILOT
# ════════════════════════════════════════════════════════════════════════════

# Exercice 1 : Fonction de détection des outliers (IQR method)
# def detect_outliers(df: pd.DataFrame, column: str, factor: float = 1.5) -> pd.DataFrame:


# Exercice 2 : Fonction de pivot dynamique
# def create_pivot_table(
#     df: pd.DataFrame,
#     index: List[str],
#     columns: str,
#     values: str,
#     aggfunc: str = 'sum'
# ) -> pd.DataFrame:


# Exercice 3 : Fonction de comparaison période vs période précédente
# def compare_periods(
#     df: pd.DataFrame,
#     date_column: str,
#     value_column: str,
#     period: str = 'month'  # 'day', 'week', 'month', 'year'
# ) -> pd.DataFrame:
