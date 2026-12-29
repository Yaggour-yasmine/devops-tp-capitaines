# devops-tp--equipe-
## Pipeline CI

![CI](https://github.com/Yaggour-yasmine/devops-tp-capitaines/actions/workflows/ci.yml/badge.svg)

### Fonctionnement

Pull Request → Quality + Security → Review → Merge

### Rôle des jobs

- Quality : Ruff vérifie le code, Pytest exécute les tests,
  Bandit analyse la sécurité Python et pip-audit vérifie les dépendances.
- Security : Gitleaks détecte les secrets et Trivy analyse les vulnérabilités.