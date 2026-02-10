"""
Module de connexion à la base de données.

Ce module fournit des utilitaires pour se connecter à PostgreSQL
et exécuter des requêtes de manière sécurisée.

Exemple d'utilisation avec Copilot :
    Tapez un commentaire décrivant ce que vous voulez faire,
    puis laissez Copilot compléter le code.
"""

import os
import logging
from contextlib import contextmanager
from typing import Optional, Dict, Any, List

import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import Engine
from sqlalchemy.exc import SQLAlchemyError

# Configuration du logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


def get_database_url() -> str:
    """
    Récupère l'URL de connexion depuis les variables d'environnement.

    Returns:
        URL de connexion PostgreSQL

    Raises:
        ValueError: Si la variable DATABASE_URL n'est pas définie

    Example:
        >>> os.environ['DATABASE_URL'] = 'postgresql://user:pass@localhost/db'
        >>> url = get_database_url()
        >>> 'postgresql' in url
        True
    """
    database_url = os.environ.get('DATABASE_URL')

    if not database_url:
        raise ValueError(
            "Variable d'environnement DATABASE_URL non définie. "
            "Format attendu: postgresql://user:password@host:port/database"
        )

    return database_url


def create_db_engine(
    pool_size: int = 5,
    max_overflow: int = 10,
    pool_recycle: int = 3600
) -> Engine:
    """
    Crée un moteur SQLAlchemy avec un pool de connexions configuré.

    Args:
        pool_size: Nombre de connexions dans le pool
        max_overflow: Connexions supplémentaires autorisées
        pool_recycle: Durée de vie d'une connexion en secondes

    Returns:
        Engine SQLAlchemy configuré

    Example:
        >>> engine = create_db_engine(pool_size=3)
        >>> type(engine).__name__
        'Engine'
    """
    return create_engine(
        get_database_url(),
        pool_size=pool_size,
        max_overflow=max_overflow,
        pool_recycle=pool_recycle,
        pool_pre_ping=True  # Vérifie que la connexion est active
    )


# Singleton pour le moteur de base de données
_engine: Optional[Engine] = None


def get_engine() -> Engine:
    """
    Retourne le moteur de base de données (singleton).

    Returns:
        Engine SQLAlchemy partagé
    """
    global _engine
    if _engine is None:
        _engine = create_db_engine()
    return _engine


@contextmanager
def get_connection():
    """
    Context manager pour obtenir une connexion à la base de données.

    La connexion est automatiquement fermée à la sortie du bloc with.

    Yields:
        Connection SQLAlchemy

    Example:
        >>> with get_connection() as conn:
        ...     result = conn.execute(text("SELECT 1"))
    """
    engine = get_engine()
    conn = engine.connect()
    try:
        yield conn
    finally:
        conn.close()


def execute_query(
    query: str,
    params: Optional[Dict[str, Any]] = None
) -> pd.DataFrame:
    """
    Exécute une requête SELECT et retourne un DataFrame.

    Args:
        query: Requête SQL avec placeholders nommés (:param)
        params: Dictionnaire des paramètres

    Returns:
        DataFrame contenant les résultats

    Raises:
        SQLAlchemyError: En cas d'erreur SQL

    Example:
        >>> query = "SELECT * FROM users WHERE status = :status LIMIT 10"
        >>> df = execute_query(query, {"status": "active"})
    """
    logger.info(f"Exécution de la requête: {query[:100]}...")

    try:
        with get_connection() as conn:
            df = pd.read_sql(
                text(query),
                conn,
                params=params or {}
            )

        logger.info(f"Requête exécutée avec succès: {len(df)} lignes retournées")
        return df

    except SQLAlchemyError as e:
        logger.error(f"Erreur SQL: {e}", exc_info=True)
        raise


def execute_query_chunked(
    query: str,
    params: Optional[Dict[str, Any]] = None,
    chunksize: int = 10000
):
    """
    Exécute une requête et retourne les résultats par chunks.

    Utile pour les grandes tables qui ne tiennent pas en mémoire.

    Args:
        query: Requête SQL
        params: Paramètres de la requête
        chunksize: Nombre de lignes par chunk

    Yields:
        DataFrames successifs de taille chunksize

    Example:
        >>> query = "SELECT * FROM large_table"
        >>> for chunk in execute_query_chunked(query, chunksize=5000):
        ...     process(chunk)
    """
    logger.info(f"Exécution par chunks (taille: {chunksize})")

    with get_connection() as conn:
        for chunk in pd.read_sql(
            text(query),
            conn,
            params=params or {},
            chunksize=chunksize
        ):
            yield chunk


def execute_insert(
    df: pd.DataFrame,
    table_name: str,
    schema: Optional[str] = None,
    if_exists: str = 'append'
) -> int:
    """
    Insère un DataFrame dans une table.

    Args:
        df: DataFrame à insérer
        table_name: Nom de la table cible
        schema: Schéma de la table (optionnel)
        if_exists: Action si la table existe ('append', 'replace', 'fail')

    Returns:
        Nombre de lignes insérées

    Raises:
        SQLAlchemyError: En cas d'erreur d'insertion

    Example:
        >>> df = pd.DataFrame({'col1': [1, 2], 'col2': ['a', 'b']})
        >>> rows = execute_insert(df, 'my_table', schema='analytics')
    """
    logger.info(f"Insertion de {len(df)} lignes dans {schema}.{table_name}")

    try:
        engine = get_engine()
        rows_inserted = df.to_sql(
            name=table_name,
            con=engine,
            schema=schema,
            if_exists=if_exists,
            index=False,
            method='multi'  # Insertion par lots pour la performance
        )

        logger.info(f"Insertion réussie: {len(df)} lignes")
        return len(df)

    except SQLAlchemyError as e:
        logger.error(f"Erreur d'insertion: {e}", exc_info=True)
        raise


# ════════════════════════════════════════════════════════════════════════════
# ZONE D'EXERCICE COPILOT
# Décommentez les lignes ci-dessous et laissez Copilot compléter
# ════════════════════════════════════════════════════════════════════════════

# Exercice 1 : Créez une fonction qui teste la connexion à la base
# def test_connection() -> bool:


# Exercice 2 : Créez une fonction qui retourne les tables d'un schéma
# def list_tables(schema: str = 'public') -> List[str]:


# Exercice 3 : Créez une fonction d'upsert (insert or update)
# def upsert_data(df: pd.DataFrame, table: str, key_columns: List[str]) -> int:
