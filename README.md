# devops-tp-capitaines

## Équipe et rôles

- Yasmine (A, Le Capitaine) : application Flask et dépôt Git
- Zineb (B, Le Maître des Conteneurs) : Docker et Prometheus
- Ilyass (C, Le Gardien du Pipeline) : CI et sécurité
- Haitam (D, L'Architecte du Cloud) : Terraform et déploiement

## Commandes Python (Windows)

```powershell
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt -r requirements-dev.txt
pytest
python app.py
```

## Pipeline CI

![CI](https://github.com/Yaggour-yasmine/devops-tp-capitaines/actions/workflows/ci.yml/badge.svg)

### Fonctionnement

Pull Request → Quality + Security → Review → Merge

### Rôle des jobs

- Quality : Ruff vérifie le code, Pytest exécute les tests,
  Bandit analyse la sécurité Python et pip-audit vérifie les dépendances.
- Security : Gitleaks détecte les secrets et Trivy analyse les vulnérabilités.