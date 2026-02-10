# GitHub Copilot pour Data Analysts
## Optimiser SQL & Python dans VS Code

---

# 📑 Sommaire

1. [Introduction à GitHub Copilot](#slide-1--introduction)
2. [Installation requise](#slide-2--installation)
3. [Configuration recommandée](#slide-3--configuration)
4. [Extensions SQL et Python](#slide-4--extensions)
5. [Custom Instructions](#slide-5--custom-instructions)
6. [Prompts efficaces](#slide-6--prompts)
7. [Validation du code](#slide-7--validation)
8. [Conclusion & Ressources](#slide-8--conclusion)

---

# SLIDE 1 : Introduction

## Qu'est-ce que GitHub Copilot ?

GitHub Copilot est un assistant de codage alimenté par l'IA qui :
- Génère du code à partir de commentaires et de contexte
- Propose des suggestions inline en temps réel
- Offre un chat interactif pour des questions complexes
- S'adapte à votre style de code via des instructions personnalisées

## Modèles IA disponibles

| Modèle | Caractéristiques | Usage recommandé |
|--------|------------------|------------------|
| GPT-4o | Rapide, polyvalent | Codage quotidien |
| Claude Sonnet | Raisonnement avancé | Requêtes complexes |
| Gemini Flash | Très rapide | Suggestions simples |

## Objectifs de cette formation

À la fin de cette session, vous serez capables de :

1. ✅ Configurer un environnement VS Code optimisé pour SQL & Python
2. ✅ Écrire des prompts efficaces pour générer du code de qualité
3. ✅ Personnaliser Copilot avec des instructions adaptées à votre équipe
4. ✅ Valider et vérifier les suggestions avant de les utiliser

## Cas d'usage pour Data Analysts

```
┌─────────────────────────────────────────────────────────────┐
│                  GÉNÉRATION DE CODE                         │
├─────────────────────────────────────────────────────────────┤
│ • Requêtes SQL complexes (agrégations, CTEs, window func)   │
│ • Transformations Pandas (nettoyage, enrichissement)        │
│ • Scripts ETL complets                                      │
│ • Connexions base de données                                │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                  PRODUCTIVITÉ                               │
├─────────────────────────────────────────────────────────────┤
│ • Documentation automatique (docstrings, commentaires)      │
│ • Débogage assisté                                          │
│ • Optimisation de requêtes                                  │
│ • Génération de tests                                       │
└─────────────────────────────────────────────────────────────┘
```

---

# SLIDE 2 : Installation

## Prérequis

### 1. Compte GitHub avec licence Copilot

- **Copilot Individual** : 10$/mois
- **Copilot Business** : 19$/utilisateur/mois (géré par l'entreprise)
- **Copilot Enterprise** : 39$/utilisateur/mois

Vérifier votre accès : [github.com/settings/copilot](https://github.com/settings/copilot)

### 2. Visual Studio Code

Version minimale recommandée : **1.102+**

```bash
# Linux (Debian/Ubuntu)
sudo snap install code --classic

# macOS
brew install --cask visual-studio-code

# Windows
winget install Microsoft.VisualStudioCode
```

### 3. Extensions obligatoires

Ouvrez VS Code, puis `Ctrl+Shift+X` pour accéder aux extensions :

| Extension | Identifiant | Installation |
|-----------|-------------|--------------|
| GitHub Copilot | `GitHub.copilot` | Obligatoire |
| GitHub Copilot Chat | `GitHub.copilot-chat` | Obligatoire |

### 4. Connexion

1. Ouvrir la palette de commandes : `Ctrl+Shift+P`
2. Taper : "GitHub Copilot: Sign In"
3. Suivre les instructions dans le navigateur
4. Vérifier l'icône Copilot dans la barre de statut (en bas)

### 5. Test rapide

Créez un fichier `test.py` et tapez :
```python
# Fonction qui calcule la moyenne d'une liste de nombres
```
Attendez que Copilot propose une suggestion, puis appuyez sur `Tab` pour l'accepter.

---

# SLIDE 3 : Configuration

## Paramètres recommandés (settings.json)

Accès : `Ctrl+Shift+P` → "Preferences: Open User Settings (JSON)"

```json
{
  // Activer les suggestions inline
  "editor.inlineSuggest.enabled": true,

  // Activation par langage
  "github.copilot.enable": {
    "*": true,
    "python": true,
    "sql": true,
    "markdown": true,
    "plaintext": false  // Sécurité : désactiver pour les notes
  },

  // Indexation du workspace
  "github.copilot.chat.indexing.enabled": true,

  // Fichiers d'instructions personnalisées
  "github.copilot.chat.useInstructionFiles.enabled": true
}
```

## Raccourcis clavier essentiels

| Action | Windows/Linux | macOS |
|--------|---------------|-------|
| Accepter suggestion | `Tab` | `Tab` |
| Rejeter | `Esc` | `Esc` |
| Suggestion suivante | `Alt+]` | `Option+]` |
| Suggestion précédente | `Alt+[` | `Option+[` |
| Afficher alternatives | `Ctrl+Enter` | `Cmd+Enter` |
| Ouvrir Copilot Chat | `Ctrl+Alt+I` | `Cmd+Option+I` |

## Choix du modèle IA

Dans le chat Copilot, cliquez sur le nom du modèle pour changer :

- **GPT-4o** : Bon équilibre vitesse/qualité (recommandé)
- **Claude Sonnet** : Meilleur raisonnement pour requêtes complexes
- **o1 / o3-mini** : Raisonnement avancé (plus lent)

---

# SLIDE 4 : Extensions

## Stack recommandée pour Data Analysts

### Extensions Python

| Extension | Description | Priorité |
|-----------|-------------|----------|
| Python (`ms-python.python`) | Support Python complet | ⭐⭐⭐ |
| Pylance (`ms-python.vscode-pylance`) | IntelliSense avancé | ⭐⭐⭐ |
| Jupyter (`ms-toolsai.jupyter`) | Notebooks interactifs | ⭐⭐⭐ |
| Black Formatter | Formatage automatique | ⭐⭐ |
| Data Wrangler | Exploration visuelle | ⭐⭐ |

### Extensions SQL

| Extension | Description | Priorité |
|-----------|-------------|----------|
| SQLTools (`mtxr.sqltools`) | Gestionnaire multi-DB | ⭐⭐⭐ |
| SQLTools PostgreSQL Driver | Connexion PostgreSQL | ⭐⭐⭐ |
| PostgreSQL (Microsoft) | IntelliSense + @pgsql | ⭐⭐ |
| DBCode | SQL + Copilot intégré | ⭐ |

### Extensions Data

| Extension | Description |
|-----------|-------------|
| Rainbow CSV | Coloration des CSV |
| Excel Viewer | Aperçu des fichiers Excel |
| Markdown All in One | Édition Markdown |

## Installation rapide

Ouvrez le terminal VS Code et exécutez :

```bash
code --install-extension github.copilot
code --install-extension github.copilot-chat
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension mtxr.sqltools
code --install-extension mtxr.sqltools-driver-pg
```

---

# SLIDE 5 : Custom Instructions

## Architecture des fichiers d'instructions

```
📁 mon-projet/
├── 📁 .github/
│   ├── 📄 copilot-instructions.md      ← Instructions globales
│   └── 📁 instructions/
│       ├── 📄 python.instructions.md   ← Règles Python
│       └── 📄 sql.instructions.md      ← Règles SQL
└── 📁 .github/prompts/
    └── 📄 query-builder.prompt.md      ← Prompts réutilisables
```

## Fichier principal : copilot-instructions.md

Ce fichier est **toujours actif** pour toutes les interactions avec Copilot dans le projet.

```markdown
# Instructions GitHub Copilot - Équipe Data

## Contexte
Tu assistes une équipe de Data Analysts (Python + SQL).

## Conventions
- Commentaires en français, code en anglais
- Docstrings au format Google Style
- Mots-clés SQL en MAJUSCULES

## Sécurité
- JAMAIS de credentials dans le code
- Toujours utiliser des requêtes paramétrées
```

## Instructions spécifiques par type de fichier

Fichier `.github/instructions/python.instructions.md` :

```yaml
---
applyTo: "**/*.py"
description: "Standards Python pour Data"
---

# Règles Python
- Type hints obligatoires
- Vectoriser les opérations Pandas
- Utiliser .loc/.iloc pour l'indexation
```

## Commande /init

Dans le chat Copilot, tapez `/init` pour générer automatiquement un fichier d'instructions de base adapté à votre projet.

---

# SLIDE 6 : Prompts efficaces

## Principe fondamental

> **Plus de contexte = Meilleures suggestions**

## Anatomie d'un bon prompt SQL

```sql
-- ❌ MAUVAIS : Trop vague
-- Calcule le CA par client

-- ✅ BON : Contexte complet
-- Tables disponibles :
-- - customers (customer_id, name, segment, region_id)
-- - orders (order_id, customer_id, total_amount, status, order_date)
--
-- Objectif : Top 10 clients par CA sur les 6 derniers mois
-- Inclure : nom, segment, nombre de commandes, CA total
-- Exclure : commandes annulées
-- Tri : CA décroissant
```

## Pattern Python avec contexte

```python
# ❌ MAUVAIS
# Nettoie le dataframe

# ✅ BON
# Fonction de nettoyage pour un DataFrame de ventes :
# - Colonnes : date (str DD/MM/YYYY), montant (float), client_id (int)
# - Supprimer les doublons sur client_id + date
# - Convertir date en datetime
# - Remplir les montants manquants par 0
# - Retourner le DataFrame nettoyé avec log du nombre de lignes
def clean_sales_data(df: pd.DataFrame) -> pd.DataFrame:
```

## Utilisation du chat

### Références contextuelles

| Référence | Usage |
|-----------|-------|
| `#file:nom.py` | Inclut le contenu d'un fichier |
| `#selection` | Code actuellement sélectionné |
| `@workspace` | Recherche dans tout le projet |
| `#codebase` | Analyse du code base |
| `#terminal` | Dernière sortie du terminal |

### Exemples de prompts chat

```
@workspace Comment les connexions DB sont-elles gérées ?

Optimise cette requête pour PostgreSQL, la table orders
contient 10M de lignes : #selection

Génère des tests unitaires pour #file:etl_pipeline.py

Explique cette erreur et propose une solution : #terminal
```

## Prompts réutilisables (.prompt.md)

Créez des fichiers dans `.github/prompts/` :

```markdown
---
mode: "agent"
description: "Génère une requête SQL à partir d'un schéma"
---

# Générateur SQL

1. Demande le schéma des tables
2. Demande l'objectif en langage naturel
3. Génère une requête optimisée avec commentaires
```

---

# SLIDE 7 : Validation

## Règle d'or

> ⚠️ **Copilot suggère, VOUS validez**
>
> L'IA accélère votre travail mais ne remplace pas votre expertise.

## Checklist SQL

| Vérification | Pourquoi |
|--------------|----------|
| ✅ Requêtes paramétrées | Éviter les injections SQL |
| ✅ Colonnes explicites | Pas de `SELECT *` en production |
| ✅ Alias clairs | Lisibilité et maintenance |
| ✅ LIMIT en dev | Éviter les timeouts |
| ✅ Vérifier les JOINs | Éviter les produits cartésiens |

**Test systématique :**
```sql
EXPLAIN ANALYZE
SELECT ...
```

## Checklist Python

| Vérification | Pourquoi |
|--------------|----------|
| ✅ Imports valides | Packages existants |
| ✅ Types de données | Tester avec données réelles |
| ✅ Gestion d'erreurs | Try/except appropriés |
| ✅ Pas de credentials | Jamais en dur |
| ✅ Vectorisation | Performance Pandas |

## Workflow recommandé

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│  GÉNÉRER    │───▶│    LIRE     │───▶│   TESTER    │
│  (Copilot)  │    │ (Comprendre)│    │ (Échantillon)│
└─────────────┘    └─────────────┘    └─────────────┘
                                              │
                   ┌─────────────┐    ┌───────▼─────┐
                   │   ITÉRER    │◀───│  VALIDER    │
                   │ (Si besoin) │    │ (Résultats) │
                   └─────────────┘    └─────────────┘
```

## Commandes utiles

| Commande | Action |
|----------|--------|
| `/explain` | Explique le code sélectionné |
| `/fix` | Propose une correction |
| `/tests` | Génère des tests unitaires |
| `/doc` | Génère la documentation |

---

# SLIDE 8 : Conclusion

## Points clés à retenir

1. **Contexte = Qualité**
   - Fournissez le schéma des tables
   - Décrivez les contraintes et objectifs
   - Utilisez les références (#file, @workspace)

2. **Instructions personnalisées**
   - Créez `.github/copilot-instructions.md`
   - Adaptez à vos standards d'équipe
   - Utilisez `/init` pour démarrer

3. **Validation systématique**
   - Lisez et comprenez chaque suggestion
   - Testez sur des échantillons
   - Vérifiez sécurité et performance

4. **Itération**
   - Affinez vos prompts
   - Partagez les bons patterns avec l'équipe

## Actions immédiates

- [ ] Installer les extensions recommandées
- [ ] Configurer settings.json
- [ ] Créer copilot-instructions.md dans vos projets
- [ ] Tester les patterns sur vos cas d'usage

## Ressources

| Ressource | URL |
|-----------|-----|
| Documentation officielle | [docs.github.com/copilot](https://docs.github.com/en/copilot) |
| Tutoriels | [GitHub Copilot Tutorials](https://docs.github.com/en/copilot/tutorials) |
| Tips VS Code | [code.visualstudio.com/docs/copilot](https://code.visualstudio.com/docs/copilot/copilot-tips-and-tricks) |
| Custom Instructions | [Custom Instructions Guide](https://code.visualstudio.com/docs/copilot/customization/custom-instructions) |
| Prompts communautaires | [github.com/github/awesome-copilot](https://github.com/github/awesome-copilot) |

---

## ❓ Q&A

### Questions fréquentes

**Q: Copilot peut-il accéder à notre base de données ?**
> Non, Copilot travaille uniquement sur le code et le contexte fourni dans VS Code. Il n'a pas d'accès réseau aux systèmes externes.

**Q: Le code généré est-il confidentiel ?**
> Avec Copilot Business/Enterprise, le code n'est pas utilisé pour entraîner les modèles. Vérifiez les politiques de votre licence.

**Q: Comment éviter les suggestions obsolètes ?**
> Utilisez des instructions personnalisées pour spécifier les versions et pratiques actuelles. Validez toujours manuellement.

**Q: Puis-je utiliser Copilot en hors-ligne ?**
> Non, Copilot nécessite une connexion internet pour fonctionner.

---

*Formation créée avec ❤️ pour l'équipe Data Analytics*
