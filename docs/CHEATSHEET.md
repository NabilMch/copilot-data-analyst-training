# 📋 GitHub Copilot - Cheat Sheet

## Raccourcis clavier

| Action | Windows/Linux | macOS |
|--------|---------------|-------|
| **Suggestions inline** |
| Accepter suggestion | `Tab` | `Tab` |
| Rejeter | `Esc` | `Esc` |
| Suggestion suivante | `Alt + ]` | `Option + ]` |
| Suggestion précédente | `Alt + [` | `Option + [` |
| Afficher les alternatives | `Ctrl + Enter` | `Cmd + Enter` |
| **Chat Copilot** |
| Ouvrir le chat | `Ctrl + Alt + I` | `Cmd + Option + I` |
| Chat inline | `Ctrl + I` | `Cmd + I` |
| **Édition** |
| Compléter en ligne | `Alt + \` | `Option + \` |
| Déclencher suggestion | `Ctrl + Space` | `Ctrl + Space` |

---

## Commandes du chat

| Commande | Description |
|----------|-------------|
| `/explain` | Explique le code sélectionné |
| `/fix` | Propose une correction pour le code |
| `/tests` | Génère des tests unitaires |
| `/doc` | Génère la documentation |
| `/init` | Crée un fichier copilot-instructions.md |
| `/new` | Crée un nouveau fichier/projet |
| `/clear` | Efface l'historique du chat |

---

## Références contextuelles

| Référence | Description | Exemple |
|-----------|-------------|---------|
| `#file:nom` | Inclut un fichier | `#file:utils.py` |
| `#selection` | Code sélectionné | `Optimise #selection` |
| `@workspace` | Cherche dans le projet | `@workspace où est la config DB ?` |
| `#codebase` | Analyse le code base | `#codebase find auth logic` |
| `#terminal` | Dernière sortie terminal | `Explique #terminal` |
| `#problems` | Erreurs/warnings actuels | `Corrige #problems` |

---

## Patterns de prompts SQL

### Prompt avec contexte complet
```sql
-- Tables :
-- - customers (customer_id, name, email, segment)
-- - orders (order_id, customer_id, total, status, date)
--
-- Objectif : [description claire]
-- Contraintes : [filtres, exclusions]
-- Résultat : [colonnes attendues]
```

### Prompt d'optimisation
```
Optimise cette requête pour PostgreSQL :
- Table principale : 10M lignes
- Index existants : [liste]
- Objectif de performance : [temps cible]

[coller la requête]
```

---

## Patterns de prompts Python

### Prompt de fonction
```python
# Fonction qui [action] :
# - Entrées : [paramètres avec types]
# - Traitement : [étapes]
# - Sortie : [type de retour]
# - Gestion d'erreurs : [cas à gérer]
def nom_fonction(params) -> ReturnType:
```

### Prompt de transformation Pandas
```python
# Pipeline de transformation :
# 1. [étape 1]
# 2. [étape 2]
# 3. [étape 3]
# Colonnes source : [liste]
# Colonnes résultat : [liste]
```

---

## Checklist de validation

### SQL
- [ ] Requêtes paramétrées (pas de concaténation)
- [ ] Colonnes explicites (pas de `SELECT *`)
- [ ] Alias clairs avec `AS`
- [ ] Conditions WHERE vérifiées
- [ ] JOINs validés
- [ ] `LIMIT` pour les tests
- [ ] `EXPLAIN ANALYZE` exécuté

### Python
- [ ] Imports valides
- [ ] Type hints présents
- [ ] Docstring complète
- [ ] Gestion d'erreurs
- [ ] Pas de credentials en dur
- [ ] Opérations vectorisées (Pandas)
- [ ] Tests passent

---

## Structure des instructions Copilot

```
.github/
├── copilot-instructions.md      # Global (toujours actif)
├── instructions/
│   ├── python.instructions.md   # applyTo: "**/*.py"
│   └── sql.instructions.md      # applyTo: "**/*.sql"
└── prompts/
    └── mon-prompt.prompt.md     # Prompt réutilisable
```

### Format d'un fichier .instructions.md
```yaml
---
applyTo: "**/*.py"
description: "Description courte"
name: "Nom optionnel"
---

# Contenu des instructions en Markdown
```

---

## Ressources

| Ressource | Lien |
|-----------|------|
| Documentation | [docs.github.com/copilot](https://docs.github.com/en/copilot) |
| Tutoriels | [Copilot Tutorials](https://docs.github.com/en/copilot/tutorials) |
| Tips VS Code | [VS Code Tips](https://code.visualstudio.com/docs/copilot/copilot-tips-and-tricks) |
| Custom Instructions | [Instructions Guide](https://code.visualstudio.com/docs/copilot/customization/custom-instructions) |
| Settings Reference | [Settings Ref](https://code.visualstudio.com/docs/copilot/reference/copilot-settings) |
| Awesome Copilot | [github.com/github/awesome-copilot](https://github.com/github/awesome-copilot) |
