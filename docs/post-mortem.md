# Post-mortem : panne simulée et retour arrière (31-12-2026, heure de Paris)

## Résumé
L'application a été arrêtée volontairement, détectée par Prometheus, puis relancée. Un retour arrière a ensuite été fait avec Terraform.

## Chronologie
- 19:00 : état normal, up = 1
- 20:34 : premier arrêt, annulé par un redémarrage involontaire (prometheus dépend de app)
- 20:38:11 : arrêt de l'application (panne)
- 20:44 : up = 0 capturé
- 20:45:09 : redémarrage
- 20:47 : up = 1, service rétabli
- 20:51 : version 07462ab déployée, /about répond 200
- 20:54 : retour à la version a78e0ce, /health 200 et /about 404

## Impact
Application indisponible environ 7 minutes (environnement local de test).

## Problèmes rencontrés
- `docker compose up -d prometheus` a relancé l'application.
- Port 8080 déjà occupé : passage sur 8081.

## Actions d'amélioration
- Ajouter une alerte Prometheus quand up = 0.
- Vérifier que le port est libre avant de déployer.
- Étiqueter les images avec un numéro de version, pour faciliter le retour arrière.
docs\post-mortem.md