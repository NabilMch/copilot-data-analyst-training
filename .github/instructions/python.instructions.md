---
applyTo: "**/*.py"
description: "Standards de codage Python pour l'équipe Data Analytics"
name: "Python Data Standards"
---

# Règles Python - Data Analytics

## Imports

Organiser les imports dans cet ordre :
1. Bibliothèques standard
2. Bibliothèques tierces
3. Imports locaux

```python
# Bibliothèques standard
import os
import logging
from datetime import datetime, timedelta
from typing import Optional, List, Dict, Any

# Bibliothèques tierces
import pandas as pd
import numpy as np
from sqlalchemy import create_engine

# Imports locaux
from src.database import get_connection
from src.utils import validate_input
```

## Fonctions - Template standard

```python
def process_data(
    df: pd.DataFrame,
    columns: List[str],
    *,
    fillna_value: Any = None,
    drop_duplicates: bool = True
) -> pd.DataFrame:
    """
    Traite un DataFrame selon les paramètres spécifiés.

    Args:
        df: DataFrame source à traiter
        columns: Liste des colonnes à conserver
        fillna_value: Valeur de remplacement pour les NA (défaut: None)
        drop_duplicates: Supprimer les doublons (défaut: True)

    Returns:
        DataFrame traité avec les transformations appliquées

    Raises:
        ValueError: Si une colonne demandée n'existe pas
        TypeError: Si df n'est pas un DataFrame

    Example:
        >>> df = pd.DataFrame({'a': [1, 2], 'b': [3, 4]})
        >>> result = process_data(df, columns=['a'])
        >>> len(result.columns)
        1
    """
    if not isinstance(df, pd.DataFrame):
        raise TypeError("Le paramètre 'df' doit être un pandas DataFrame")

    missing_cols = set(columns) - set(df.columns)
    if missing_cols:
        raise ValueError(f"Colonnes introuvables: {missing_cols}")

    result = df[columns].copy()

    if drop_duplicates:
        result = result.drop_duplicates()

    if fillna_value is not None:
        result = result.fillna(fillna_value)

    return result
```

## Pandas - Patterns recommandés

### Lecture de fichiers
```python
# Toujours spécifier les types et l'encodage
df = pd.read_csv(
    filepath,
    dtype={
        'id': 'int64',
        'name': 'string',
        'amount': 'float64',
        'date': 'string'  # Parser ensuite
    },
    parse_dates=['date'],
    encoding='utf-8',
    na_values=['', 'NULL', 'N/A']
)
```

### Chaînage d'opérations
```python
# Utiliser le chaînage avec parenthèses pour la lisibilité
result = (
    df
    .query("status == 'active'")
    .assign(
        total_ttc=lambda x: x['total_ht'] * 1.20,
        year=lambda x: x['date'].dt.year
    )
    .groupby(['year', 'category'])
    .agg(
        count=('id', 'count'),
        total=('total_ttc', 'sum'),
        moyenne=('total_ttc', 'mean')
    )
    .reset_index()
    .sort_values('total', ascending=False)
)
```

### Éviter les anti-patterns
```python
# ❌ ÉVITER : boucle sur DataFrame
for idx, row in df.iterrows():
    df.loc[idx, 'new_col'] = row['col1'] * 2

# ✅ PRÉFÉRER : vectorisation
df['new_col'] = df['col1'] * 2

# ❌ ÉVITER : indexation directe
value = df[df['id'] == 123]['name']

# ✅ PRÉFÉRER : .loc avec conditions
value = df.loc[df['id'] == 123, 'name']
```

## Connexion base de données

```python
from sqlalchemy import create_engine, text
from contextlib import contextmanager
import os

@contextmanager
def get_db_connection():
    """
    Context manager pour la connexion à la base de données.

    Yields:
        Connection SQLAlchemy

    Example:
        >>> with get_db_connection() as conn:
        ...     df = pd.read_sql(query, conn)
    """
    engine = create_engine(
        os.environ['DATABASE_URL'],
        pool_pre_ping=True,
        pool_recycle=3600
    )
    conn = engine.connect()
    try:
        yield conn
    finally:
        conn.close()


def execute_query(query: str, params: Optional[Dict] = None) -> pd.DataFrame:
    """
    Exécute une requête SQL et retourne un DataFrame.

    Args:
        query: Requête SQL (peut contenir des placeholders :param)
        params: Dictionnaire des paramètres (optionnel)

    Returns:
        DataFrame avec les résultats de la requête
    """
    with get_db_connection() as conn:
        return pd.read_sql(
            text(query),
            conn,
            params=params or {}
        )
```

## Logging

```python
import logging

# Configuration du logger
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    datefmt='%Y-%m-%d %H:%M:%S'
)
logger = logging.getLogger(__name__)

# Utilisation
logger.info(f"Traitement de {len(df)} lignes")
logger.warning(f"Valeurs manquantes détectées: {df.isna().sum().sum()}")
logger.error(f"Erreur lors du chargement: {e}", exc_info=True)
```
