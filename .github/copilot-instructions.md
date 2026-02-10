# Instructions GitHub Copilot - Équipe Data Analytics

## 🎯 Contexte du projet

**Formation & Kit Copilot** pour Data Analysts utilisant SQL et Python.

**Dépôt** : copilot-data-analyst-training  
**Stack** : Python (Pandas/SQLAlchemy) + PostgreSQL + VS Code  
**Objectif** : Guider les analystes avec Copilot pour requêtes SQL analytiques et transformations Pandas

### Langues

- **Code, Variables, Fonctions** : Anglais
- **Commentaires, Logs, Messages d'erreur** : Français

---

## 🏗️ Architecture et flux de travail

### Stack technique

- **BD** : PostgreSQL via SQLAlchemy (cf. [examples/python/01_connexion_database.py](examples/python/01_connexion_database.py))
- **Python** : Pandas DataFrames, type hints obligatoires, PEP 8 (88 caractères max)
- **SQL** : Requêtes analytiques paramétrées (CTEs, window functions, agrégations)

### Patterns clés

1. **Connexion sécurisée** : `get_engine()` singleton + context manager `get_connection()`
2. **Requêtes paramétrées** : `execute_query(query, params={"key": value})`
3. **Lecture par chunks** : `execute_query_chunked()` pour données volumineuses
4. **Transformations Pandas** : Vectorisées, pas de boucles, chaînées avec parenthèses

### Fichiers de référence

- **Exemples Python** : [examples/python/01_connexion_database.py](examples/python/01_connexion_database.py), [02_transformations_pandas.py](examples/python/02_transformations_pandas.py)
- **Exemples SQL** : [examples/sql/01_requetes_analytiques.sql](examples/sql/01_requetes_analytiques.sql)
- **Instructions détaillées** : [.github/instructions/python.instructions.md](.github/instructions/python.instructions.md), [sql.instructions.md](.github/instructions/sql.instructions.md)

---

## 🐍 Standards Python

### Imports et structure

```python
import os
import logging
from typing import Optional, Dict, List
from contextlib import contextmanager

import pandas as pd
from sqlalchemy import create_engine, text
```

### Fonctions - Template

```python
def process_data(
    df: pd.DataFrame,
    columns: List[str],
    *,
    fillna_value: Optional[Any] = None
) -> pd.DataFrame:
    """
    Traite un DataFrame selon les paramètres.

    Args:
        df: DataFrame source
        columns: Colonnes à conserver
        fillna_value: Valeur pour NA (défaut None)

    Returns:
        DataFrame traité

    Raises:
        ValueError: Colonne introuvable
    """
    if not isinstance(df, pd.DataFrame):
        raise TypeError("Paramètre df doit être un DataFrame")
    # ...
```

### Pandas patterns

- **Indexation** : `.loc[]` ou `.iloc[]` (jamais par défaut)
- **Vectorisation** : Pas de boucles `for` sur DataFrames
- **Types** : Spécifier `dtype` lors de lectures
- **Chaînage** : Opérations lisibles entre parenthèses

### Gestion d'erreurs

- Exceptions spécifiques (pas de `except:` nu)
- Logger avec module `logging`
- Messages d'erreur explicites en français

---

## 🔍 Standards SQL

### Formatage

```sql
SELECT
    t.column_one                    AS colonne_un,
    COUNT(DISTINCT t.id)           AS nombre,
    SUM(t.amount)                   AS total
FROM schema.table_name AS t
INNER JOIN other_table AS ot
    ON t.fk = ot.pk
WHERE
    t.status = 'active'
    AND t.date >= :start_date
GROUP BY
    t.column_one
ORDER BY
    total DESC;
```

### Règles

- **Mots-clés** : MAJUSCULES
- **Noms** : snake_case
- **Alias** : Obligatoires, 2-3 lettres (o pour orders, c pour customers)
- **Pas SELECT \*** : Lister explicitement les colonnes

### Requêtes paramétrées

```python
query = "SELECT * FROM users WHERE status = :status LIMIT 10"
df = execute_query(query, {"status": "active"})
```

### En-tête pour requêtes complexes

```sql
-- ════════════════════════════════════════════════════════════════
-- Description : [Objectif]
-- Tables      : [Schéma.table]
-- Index req.  : [Recommandations]
-- ════════════════════════════════════════════════════════════════
```

---

## 🔐 Sécurité

- **JAMAIS** : Credentials, API keys, tokens dans le code
- **TOUJOURS** : Variables d'environnement (`DATABASE_URL` via `.env`)
- **Requêtes paramétrées** : Éviter concaténation de chaînes
- **Logging** : Pas de données personnelles (PII)

---

## 📋 Checklist pour IA

Quand on demande du code :

**Python** :

- [ ] Docstring Google Style complète (Args, Returns, Raises, Example)
- [ ] Type hints sur tous les paramètres et retours
- [ ] Gestion d'erreurs spécifiques
- [ ] Logs en français
- [ ] Imports ordonnés (stdlib → libs → local)

**SQL** :

- [ ] Requête paramétrée (`:param`)
- [ ] Alias explicites sur toutes les jointures
- [ ] En-tête descriptif si >20 lignes
- [ ] LIMIT pour dev/test

**Pandas** :

- [ ] Vectorisé (pas de boucles)
- [ ] `.loc[]`/`.iloc[]` pour indexation
- [ ] Type `dtype` spécifiés
- [ ] Chaîné lisiblement
