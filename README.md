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
## Déploiement Terraform

Depuis le dossier `infra`, initialiser Terraform :

```powershell
terraform init
```

Staging utilise le workspace `default` et le port 8080. Production utilise le workspace `production` et le port 8081. Chaque workspace possède son propre state.

Les commandes de déploiement utilisées :

```powershell
$img = "ghcr.io/yaggour-yasmine/devops-tp-capitaines:latest"
terraform workspace select default
terraform apply -var "image=$img"
terraform workspace new production
terraform apply -var "image=$img" -var "environment=production" -var "external_port=8081"
```

Vérifications effectuées :

```powershell
curl.exe http://localhost:8080/health
curl.exe http://localhost:8081/health
terraform workspace list
docker ps
```

Les deux endpoints ont renvoyé `{"status":"ok"}`. Les conteneurs staging et production sont devenus `healthy`. Docker Desktop doit être démarré ; juste après le lancement, leur état peut afficher `starting` avant de passer à `healthy`.
## Docker et Prometheus

### Construction et démarrage local

```bash
docker compose up --build -d
docker compose ps
curl http://localhost:5000/health
```

Prometheus : http://localhost:9090

La requête `up` doit retourner 1.

### Utilisation de l'image publiée sur GHCR

```bash
docker pull ghcr.io/yaggour-yasmine/devops-tp-capitaines:latest
docker run --rm -p 5000:5000 ghcr.io/yaggour-yasmine/devops-tp-capitaines:latest
```

Dans un autre terminal :

```bash
curl http://localhost:5000/health
```

Résultat attendu : `{"status":"ok"}`.
