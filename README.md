# 🚀 GitHub Copilot pour Data Analysts

Kit de formation complet pour optimiser l'utilisation de GitHub Copilot avec SQL et Python dans Visual Studio Code.

## 📁 Structure du projet

```
copilot-data-analyst-training/
├── .vscode/
│   ├── settings.json          # Configuration VS Code optimisée
│   └── extensions.json        # Extensions recommandées
├── .github/
│   ├── copilot-instructions.md           # Instructions globales Copilot
│   ├── instructions/
│   │   ├── python.instructions.md        # Règles Python
│   │   └── sql.instructions.md           # Règles SQL
│   └── prompts/
│       ├── query-from-schema.prompt.md   # Générateur de requêtes SQL
│       ├── pandas-transformation.prompt.md # Transformations Pandas
│       └── code-review.prompt.md         # Assistant de revue de code
├── examples/
│   ├── python/
│   │   ├── 01_connexion_database.py      # Connexions DB sécurisées
│   │   └── 02_transformations_pandas.py  # Patterns Pandas
│   └── sql/
│       ├── 01_requetes_analytiques.sql   # Requêtes type
│       └── 02_schema_reference.sql       # Schéma de référence
├── docs/
│   └── PRESENTATION.md        # Support de présentation complet
└── README.md                  # Ce fichier
```

## 🚀 Démarrage rapide

### 1. Installer les extensions

Ouvrez ce dossier dans VS Code. Une notification apparaîtra pour installer les extensions recommandées.

Ou installez manuellement :
```bash
code --install-extension github.copilot
code --install-extension github.copilot-chat
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension mtxr.sqltools
code --install-extension mtxr.sqltools-driver-pg
```

### 2. Se connecter à GitHub Copilot

1. `Ctrl+Shift+P` (ou `Cmd+Shift+P` sur macOS)
2. Taper : "GitHub Copilot: Sign In"
3. Suivre les instructions

### 3. Tester

Ouvrez `examples/python/01_connexion_database.py` et explorez les zones d'exercice en bas du fichier.

## 📖 Contenu de la formation

### Slides de présentation

Le fichier `docs/PRESENTATION.md` contient le support complet :

1. **Introduction** - Qu'est-ce que Copilot, objectifs de la formation
2. **Installation** - Prérequis, extensions, configuration
3. **Configuration** - settings.json, raccourcis clavier
4. **Extensions** - Stack recommandée SQL/Python
5. **Custom Instructions** - Personnalisation par équipe
6. **Prompts efficaces** - Patterns et exemples
7. **Validation** - Bonnes pratiques, checklists
8. **Conclusion** - Ressources, Q&A

### Fichiers de configuration

| Fichier | Description |
|---------|-------------|
| `.vscode/settings.json` | Configuration VS Code optimisée pour Data Analysts |
| `.vscode/extensions.json` | Liste des extensions recommandées |
| `.github/copilot-instructions.md` | Instructions Copilot globales |

### Exemples de code

| Fichier | Contenu |
|---------|---------|
| `examples/python/01_connexion_database.py` | Connexions PostgreSQL sécurisées |
| `examples/python/02_transformations_pandas.py` | Patterns de transformation Pandas |
| `examples/sql/01_requetes_analytiques.sql` | Requêtes analytiques (agrégations, CTEs, window functions) |
| `examples/sql/02_schema_reference.sql` | Schéma de référence pour le contexte Copilot |

### Prompts réutilisables

| Fichier | Usage |
|---------|-------|
| `query-from-schema.prompt.md` | Génération de requêtes SQL à partir d'un schéma |
| `pandas-transformation.prompt.md` | Création de transformations Pandas |
| `code-review.prompt.md` | Revue de code SQL/Python |

## 💡 Utilisation des instructions Copilot

### Pour vos propres projets

1. Copiez le dossier `.github/` dans la racine de votre projet
2. Adaptez `copilot-instructions.md` à votre contexte
3. Modifiez les fichiers `*.instructions.md` selon vos standards

### Astuce : Contexte SQL

Gardez le fichier `examples/sql/02_schema_reference.sql` ouvert dans un onglet lorsque vous écrivez des requêtes. Copilot utilisera ce schéma comme contexte.

## 🔧 Configuration recommandée

### Variables d'environnement

Créez un fichier `.env` (jamais commité) :
```bash
DATABASE_URL=postgresql://user:password@localhost:5432/analytics_db
```

### Connexion SQLTools

Configurez dans les paramètres VS Code :
```json
"sqltools.connections": [
  {
    "name": "PostgreSQL Dev",
    "driver": "PostgreSQL",
    "server": "localhost",
    "port": 5432,
    "database": "analytics_db",
    "username": "analyst",
    "askForPassword": true
  }
]
```

## 📚 Ressources complémentaires

- [Documentation GitHub Copilot](https://docs.github.com/en/copilot)
- [Tutoriels officiels](https://docs.github.com/en/copilot/tutorials)
- [Tips & Tricks VS Code](https://code.visualstudio.com/docs/copilot/copilot-tips-and-tricks)
- [Custom Instructions Guide](https://code.visualstudio.com/docs/copilot/customization/custom-instructions)
- [Awesome Copilot (prompts communautaires)](https://github.com/github/awesome-copilot)

## 🤝 Contribution

Pour améliorer ce kit de formation :
1. Ajoutez vos propres exemples dans `examples/`
2. Partagez vos prompts efficaces dans `.github/prompts/`
3. Documentez les bonnes pratiques découvertes

---

*Kit de formation créé pour l'équipe Data Analytics*
