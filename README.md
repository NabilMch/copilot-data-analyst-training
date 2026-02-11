# 🎓 GitHub Copilot pour Data Analysts

![Status](https://img.shields.io/badge/status-active-green) ![License](https://img.shields.io/badge/license-MIT-blue) ![Python](https://img.shields.io/badge/python-3.9+-blue) ![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791)

Comprehensive training kit and reference guide for data analysts leveraging GitHub Copilot to accelerate SQL and Python development in VS Code. This repository combines hands-on examples, coding standards, and best practices for efficient analytics workflows.

---

## 🎯 Project Overview

**copilot-data-analyst-training** is a structured learning resource designed to help data analysts master GitHub Copilot for:

- 📊 **SQL Analytics**: Complex queries with CTEs, window functions, and parameterized statements
- 🐍 **Python Data Processing**: Pandas transformations, ETL pipelines, and database connectivity
- ⚡ **Productivity**: Generate, validate, and optimize code with AI assistance
- 📝 **Code Quality**: Maintain consistent standards across projects

### Key Objectives

✅ Configure a VS Code environment optimized for SQL & Python  
✅ Write effective prompts for high-quality code generation  
✅ Customize Copilot with team-specific instructions  
✅ Apply proven patterns and standards to analytics workflows  

---

## 🏗️ Architecture

### System Design

```
┌─────────────────────────────────────────────────────────┐
│         GitHub Copilot + VS Code Environment           │
├─────────────────────────────────────────────────────────┤
│  • Inline suggestions for Python & SQL                  │
│  • Chat for complex queries and debugging               │
│  • Custom instructions for team standards               │
│  • Database connectivity via SQLAlchemy                 │
└─────────────────────────────────────────────────────────┘
                              │
                    ┌─────────┴──────────┐
                    │                    │
        ┌───────────▼──────────┐  ┌──────▼──────────┐
        │   Python Analysis    │  │  SQL Analytics  │
        ├──────────────────────┤  ├─────────────────┤
        │ • Pandas DataFrames  │  │ • Parameterized │
        │ • Type Hints         │  │   Queries       │
        │ • Error Handling     │  │ • Window Funcs  │
        │ • Vectorization      │  │ • CTEs          │
        └──────────┬───────────┘  └────────┬────────┘
                   │                       │
                   └───────────┬───────────┘
                               │
                    ┌──────────▼──────────┐
                    │  PostgreSQL (or     │
                    │  compatible RDBMS)  │
                    └─────────────────────┘
```

### Data Flow

1. **SQL Queries** → Retrieved via SQLAlchemy
2. **Pandas DataFrames** → Transform and enrich data
3. **Validation** → Type hints and error handling
4. **Export/Logging** → Action-ready analytics outputs

---

## 📦 Technology Stack

### Core Technologies

| Component | Technology | Version | Purpose |
|-----------|-----------|---------|---------|
| **Language** | Python | 3.9+ | Data processing & automation |
| **Database** | PostgreSQL | 12+ | Relational data storage |
| **ORM** | SQLAlchemy | 2.0+ | Database connectivity |
| **Data Manipulation** | Pandas | 2.0+ | DataFrames & transformations |
| **Type Safety** | Pydantic | 2.0+ | Data validation |
| **IDE** | VS Code | 1.102+ | Code editor |
| **AI Assistant** | GitHub Copilot | Latest | Code generation & suggestions |

### Python Dependencies

```
# Core
pandas>=2.0.0
numpy>=1.24.0
sqlalchemy>=2.0.0
psycopg2-binary>=2.9.0  # PostgreSQL driver

# Data & Config
pydantic>=2.0.0
python-dotenv>=1.0.0

# Development
pytest>=7.0.0
pytest-cov>=4.0.0
black>=23.0.0
isort>=5.12.0
mypy>=1.0.0

# Optional: Jupyter & Visualization
jupyter>=1.0.0
matplotlib>=3.7.0
seaborn>=0.12.0
```

---

## 📁 Project Structure

```
copilot-data-analyst-training/
├── 📄 README.md                          # This file
├── 📄 requirements.txt                   # Python dependencies
├── 📄 .gitignore                         # Git exclusions
├── 📄 .env.example                       # Environment template
│
├── 📂 .github/
│   ├── 📄 copilot-instructions.md        # Custom Copilot rules
│   ├── 📂 prompts/
│   │   └── 📄 readme-blueprint-generator.prompt.md
│   └── 📂 instructions/
│       ├── 📄 python.instructions.md     # Python standards
│       └── 📄 sql.instructions.md        # SQL standards
│
├── 📂 docs/
│   ├── 📄 PRESENTATION.md                # Training slides
│   └── 📄 CHEATSHEET.md                  # Quick reference
│
├── 📂 examples/
│   ├── 📂 python/
│   │   ├── 📄 __init__.py
│   │   ├── 📄 01_connexion_database.py   # DB connectivity patterns
│   │   └── 📄 02_transformations_pandas.py # Pandas examples
│   │
│   └── 📂 sql/
│       ├── 📄 01_requetes_analytiques.sql # Analytics patterns
│       └── 📄 02_schema_reference.sql     # Schema documentation
│
├── 📂 .vscode/
│   └── 📄 settings.json                  # Workspace configuration
│
└── 📂 tests/                             # Test suite (optional)
    └── ...
```

### Key Files

| File | Purpose |
|------|---------|
| [.github/copilot-instructions.md](.github/copilot-instructions.md) | Team-wide Copilot rules for consistent code generation |
| [.github/instructions/python.instructions.md](.github/instructions/python.instructions.md) | Python coding standards, patterns, and conventions |
| [.github/instructions/sql.instructions.md](.github/instructions/sql.instructions.md) | SQL formatting, parameterization, and analytics patterns |
| [docs/PRESENTATION.md](docs/PRESENTATION.md) | Comprehensive training presentation with setup guides |
| [docs/CHEATSHEET.md](docs/CHEATSHEET.md) | Quick reference for Copilot shortcuts and commands |
| [examples/python/01_connexion_database.py](examples/python/01_connexion_database.py) | Secure database connection patterns |
| [examples/python/02_transformations_pandas.py](examples/python/02_transformations_pandas.py) | Vectorized data transformations |
| [examples/sql/01_requetes_analytiques.sql](examples/sql/01_requetes_analytiques.sql) | Common analytics query patterns |

---

## 🚀 Getting Started

### Prerequisites

- ✅ Python 3.9 or higher
- ✅ Visual Studio Code 1.102+
- ✅ GitHub account with Copilot access
- ✅ PostgreSQL database (or compatible RDBMS)

### 1. Installation

**Clone the repository:**

```bash
git clone https://github.com/NabilMch/copilot-data-analyst-training.git
cd copilot-data-analyst-training
```

**Set up Python environment:**

```bash
# Create virtual environment
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# Linux/macOS:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

### 2. Configuration

**Set environment variables:**

```bash
# Create .env file (copy from .env.example)
cp .env.example .env

# Edit .env with your database credentials
# DATABASE_URL=postgresql://user:password@localhost/dbname
```

**Configure VS Code:**

1. Open VS Code in the workspace: `code .`
2. Install required extensions:
   - GitHub Copilot (`GitHub.copilot`)
   - GitHub Copilot Chat (`GitHub.copilot-chat`)
   - Python (`ms-python.python`)
   - Pylance (`ms-python.vscode-pylance`)

3. Authenticate with GitHub:
   - Open Command Palette: `Ctrl+Shift+P`
   - Run: "GitHub Copilot: Sign In"
   - Follow browser authentication

4. Enable custom instructions:
   - Settings → Search "copilot.chat.useInstructionFiles"
   - Enable the setting

### 3. Quick Test

**Verify your setup by running an example:**

```bash
cd examples/python
python 01_connexion_database.py
```

Expected output: Successful database connection message

---

## 🔑 Key Features

### 1. SQL Analytics Patterns

Generate complex analytical queries with:

```sql
-- CTEs for step-by-step logic
WITH step1 AS (
    SELECT id, amount FROM orders WHERE status = 'completed'
),
step2 AS (
    SELECT customer_id, SUM(amount) as total FROM step1 GROUP BY 1
)
SELECT * FROM step2;

-- Window functions for advanced metrics
SELECT
    customer_id,
    ROW_NUMBER() OVER (ORDER BY purchase_date DESC) as rank,
    SUM(amount) OVER (PARTITION BY customer_id) as lifetime_value
FROM orders;
```

### 2. Python Data Transformations

Vectorized Pandas operations:

```python
# Chained, readable transformations (no loops)
result = (
    df
    .query("status == 'active'")
    .assign(
        total_with_tax=lambda x: x['amount'] * 1.2,
        year=lambda x: x['date'].dt.year
    )
    .groupby(['year', 'category'])
    .agg({'amount': ['sum', 'mean', 'count']})
    .reset_index()
    .sort_values('amount', ascending=False)
)
```

### 3. Secure Database Connectivity

```python
from contextlib import contextmanager
from sqlalchemy import create_engine, text

@contextmanager
def get_db_connection():
    """Secure connection context manager"""
    engine = create_engine(os.environ['DATABASE_URL'])
    conn = engine.connect()
    try:
        yield conn
    finally:
        conn.close()

# Usage
with get_db_connection() as conn:
    result = conn.execute(
        text("SELECT * FROM users WHERE status = :status"),
        {"status": "active"}
    )
```

### 4. Type-Safe Code

All functions include complete type hints:

```python
from typing import Optional, List, Dict
import pandas as pd

def process_data(
    df: pd.DataFrame,
    columns: List[str],
    *,
    fillna_value: Optional[any] = None
) -> pd.DataFrame:
    """Process DataFrame with full type safety"""
```

---

## 📖 Development Workflow

### Writing Effective Prompts

**Pattern**: Comment → Code Generation

```python
# ✅ Good: Specific, contextual
# Calculate monthly revenue by region for last 12 months, excluding cancelled orders
def calculate_monthly_revenue(df: pd.DataFrame, region_id: str) -> pd.DataFrame:

# ❌ Avoid: Vague
# Get sales data
def process():
```

**Copilot Chat Commands:**

```
/explain #selection        # Understand selected code
/fix #problems             # Fix reported issues
/tests #selection          # Generate unit tests
/doc #selection            # Create documentation
@workspace find auth logic # Search codebase
```

### Code Review Checklist

Before committing, ensure:

- [ ] **Type Hints**: All parameters and returns are annotated
- [ ] **Docstrings**: Google-style with Args, Returns, Raises, Example
- [ ] **Error Handling**: Specific exceptions, not bare `except:`
- [ ] **SQL**: No SELECT *, use aliases, parameterized queries
- [ ] **Pandas**: Vectorized (no loops), `.loc[]` for indexing
- [ ] **Security**: No credentials in code, use environment variables
- [ ] **Logging**: French language for messages

---

## 🐍 Python Standards

### Imports

```python
# Standard library first
import os
import logging
from typing import Optional, List, Dict

# Third-party libraries
import pandas as pd
import numpy as np
from sqlalchemy import create_engine

# Local imports
from src.database import get_connection
```

### Function Template

All functions should follow this structure:

```python
def analyze_sales(
    df: pd.DataFrame,
    start_date: str,
    *,
    region_id: Optional[str] = None
) -> Dict[str, any]:
    """
    Analyze sales data for specified period.

    Args:
        df: Input sales DataFrame
        start_date: Analysis start date (YYYY-MM-DD format)
        region_id: Optional region filter

    Returns:
        Dictionary with sales metrics by category

    Raises:
        ValueError: If date format is invalid
        TypeError: If df is not a DataFrame

    Example:
        >>> df = pd.read_csv('sales.csv')
        >>> results = analyze_sales(df, '2024-01-01')
        >>> 'total_revenue' in results
        True
    """
```

### Pandas Patterns

```python
# ✅ DO: Vectorized operations
df['discount_amount'] = df['price'] * 0.1

# ❌ DON'T: Loop over DataFrame
for idx, row in df.iterrows():
    df.loc[idx, 'discount'] = row['price'] * 0.1

# ✅ DO: Chain with parentheses
result = (
    df
    .query("status == 'active'")
    .groupby('category')
    .agg({'sales': 'sum'})
)

# ✅ DO: Use .loc[] for indexing
value = df.loc[df['id'] == 123, 'amount'].values[0]
```

---

## 🔍 SQL Standards

### Query Formatting

```sql
-- Clear, readable structure
SELECT
    o.order_id,
    c.customer_name,
    COUNT(oi.item_id)          AS item_count,
    SUM(oi.quantity * oi.price) AS total_amount
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE
    o.status = 'completed'
    AND o.order_date >= :start_date
GROUP BY
    o.order_id,
    c.customer_name
ORDER BY
    total_amount DESC
LIMIT 100;
```

### Key Rules

- Mots-clés en MAJUSCULES
- Noms de colonnes/tables en `snake_case`
- Alias obligatoires sur toutes les jointures
- Pas de `SELECT *` (lister explicitement les colonnes)
- Requêtes paramétrées: `:param_name`
- En-tête descriptif pour requêtes > 20 lignes

### Advanced Patterns

**CTEs for clarity:**

```sql
WITH valid_orders AS (
    SELECT * FROM orders WHERE status = 'completed'
),
customer_metrics AS (
    SELECT customer_id, COUNT(*) as order_count
    FROM valid_orders
    GROUP BY customer_id
)
SELECT * FROM customer_metrics WHERE order_count > 5;
```

**Window functions:**

```sql
SELECT
    customer_id,
    order_date,
    amount,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS order_rank,
    SUM(amount) OVER (PARTITION BY customer_id) AS lifetime_value
FROM orders;
```

---

## 🧪 Testing

### Running Tests

```bash
# Run all tests
pytest

# With coverage
pytest --cov=src --cov-report=html

# Specific test file
pytest tests/test_database.py -v
```

### Test Structure

```python
import pytest
import pandas as pd
from src.queries import fetch_active_users

def test_fetch_active_users_returns_dataframe():
    """Test that active users query returns DataFrame"""
    result = fetch_active_users()
    assert isinstance(result, pd.DataFrame)
    assert 'user_id' in result.columns

def test_fetch_active_users_filters_correctly():
    """Test that only active users are returned"""
    result = fetch_active_users()
    assert (result['status'] == 'active').all()
```

---

## 🔐 Security & Best Practices

### Environment Variables

**Never commit credentials:**

```python
# ✅ DO: Use environment variables
DATABASE_URL = os.environ.get('DATABASE_URL')
if not DATABASE_URL:
    raise ValueError("DATABASE_URL environment variable not set")

# ❌ DON'T: Hardcode credentials
conn = "postgresql://user:password@localhost/db"
```

### Parameterized Queries

```python
# ✅ DO: Use parameterized queries
query = "SELECT * FROM users WHERE email = :email"
result = execute_query(query, {"email": user_email})

# ❌ DON'T: String concatenation
query = f"SELECT * FROM users WHERE email = '{user_email}'"
```

### Error Handling

```python
# ✅ DO: Specific exceptions with logging
try:
    conn = get_database_connection()
except ConnectionError:
    logger.error("Impossible de se connecter à la base")
    raise
except Exception as e:
    logger.error(f"Erreur inattendue: {str(e)}")
    raise

# ❌ DON'T: Bare except clause
try:
    something()
except:
    pass
```

---

## 📚 Learning Resources

### Included Documentation

| Resource | Content |
|----------|---------|
| [docs/PRESENTATION.md](docs/PRESENTATION.md) | Full training slides with installation & configuration |
| [docs/CHEATSHEET.md](docs/CHEATSHEET.md) | Keyboard shortcuts, commands, and quick patterns |
| [.github/instructions/python.instructions.md](.github/instructions/python.instructions.md) | Detailed Python standards and code examples |
| [.github/instructions/sql.instructions.md](.github/instructions/sql.instructions.md) | SQL patterns and query optimization tips |

### Example Files

Refer to the `/examples` folder for working code samples:

- **[examples/python/01_connexion_database.py](examples/python/01_connexion_database.py)**: Database connectivity patterns and secure connection management
- **[examples/python/02_transformations_pandas.py](examples/python/02_transformations_pandas.py)**: Pandas data manipulation techniques
- **[examples/sql/01_requetes_analytiques.sql](examples/sql/01_requetes_analytiques.sql)**: Common analytics query patterns (RFM analysis, aggregations, window functions)
- **[examples/sql/02_schema_reference.sql](examples/sql/02_schema_reference.sql)**: Database schema documentation

### External Resources

- [GitHub Copilot Documentation](https://docs.github.com/en/copilot)
- [Pandas Documentation](https://pandas.pydata.org/docs/)
- [SQLAlchemy ORM Documentation](https://docs.sqlalchemy.org/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

---

## 👥 Contributing

### Code Style

All contributions must adhere to:

1. **Python Standards** → See [.github/instructions/python.instructions.md](.github/instructions/python.instructions.md)
2. **SQL Standards** → See [.github/instructions/sql.instructions.md](.github/instructions/sql.instructions.md)
3. **Copilot Instructions** → See [.github/copilot-instructions.md](.github/copilot-instructions.md)

### Using Copilot to Contribute

When generating code for this project:

```
1. Enable custom instructions: Settings → "copilot.chat.useInstructionFiles"
2. Use meaningful comments describing your intent
3. Ask Copilot to follow team standards:
   - "@workspace follow python.instructions.md for this function"
   - "/doc to generate documentation"
   - "/tests to create unit tests"
4. Review generated code against standards
5. Use /fix for any issues found
```

### Pull Request Process

1. Create feature branch from `main`
2. Make changes following coding standards
3. Push to your fork
4. Submit PR with description of changes
5. Ensure all tests pass: `pytest`
6. Request review from data team

---

## 📋 Checklist for Code Generation

When asking Copilot to generate code:

**Python:**
- [ ] Complete docstring (Args, Returns, Raises, Example)
- [ ] Type hints on all parameters and returns
- [ ] Specific error handling with logging
- [ ] Importing in correct order
- [ ] No loops over DataFrames (vectorized)

**SQL:**
- [ ] Parameterized query (`:param`)
- [ ] Explicit aliases on all joins
- [ ] No SELECT *
- [ ] Header comment if > 20 lines
- [ ] LIMIT for dev/test

**Documentation:**
- [ ] Comments in French
- [ ] Variable names in English
- [ ] Docstrings follow Google style
- [ ] Examples in docstrings

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 🤝 Support

### Getting Help

- 📖 Check [docs/PRESENTATION.md](docs/PRESENTATION.md) for comprehensive guides
- 📋 Reference [docs/CHEATSHEET.md](docs/CHEATSHEET.md) for quick answers
- 💬 Use Copilot Chat with `@workspace` for codebase-specific questions
- 🐛 Open an issue if you find bugs

### Quick Troubleshooting

| Issue | Solution |
|-------|----------|
| Copilot not suggesting code | Ensure custom instructions are enabled in Settings |
| Database connection fails | Check DATABASE_URL in .env and PostgreSQL service is running |
| Import errors in Python | Run `pip install -r requirements.txt` in activated venv |
| SQL formatting issues | Reference [.github/instructions/sql.instructions.md](.github/instructions/sql.instructions.md) |

---

## 🎓 Training Path

### Beginner

1. Read [docs/PRESENTATION.md](docs/PRESENTATION.md) slides 1-4
2. Follow installation and configuration steps
3. Run examples from `/examples/python` and `/examples/sql`
4. Practice with Copilot suggestions on small queries

### Intermediate

1. Study [.github/instructions/python.instructions.md](.github/instructions/python.instructions.md)
2. Study [.github/instructions/sql.instructions.md](.github/instructions/sql.instructions.md)
3. Review [examples](examples/) for patterns matching your use cases
4. Write your own queries with Copilot assistance

### Advanced

1. Create complex ETL pipelines combining Python + SQL
2. Optimize queries using Copilot's suggestions
3. Build reusable functions and modules
4. Contribute improved examples back to repository

---

## 📊 Quick Start Commands

```bash
# Install dependencies
pip install -r requirements.txt

# Run Python example
python examples/python/01_connexion_database.py

# Run tests
pytest tests/ -v

# Format code with black
black src/ examples/

# Lint with isort
isort src/ examples/

# Type checking with mypy
mypy src/ examples/
```

---

**Last Updated**: February 2026  
**Repository**: [NabilMch/copilot-data-analyst-training](https://github.com/NabilMch/copilot-data-analyst-training)  
**Maintained By**: Data Analytics Team
