# TRUSTVISION 3D — Simulateur interactif Zero Trust

> **Created by Sabir MGALLES**

**Windows:** extract the ZIP, then double click `LANCER.bat` (Python is installed via winget if missing; first launch needs internet).

Plateforme pédagogique : un **jumeau numérique 3D** d'une entreprise fictive (*Northwind Dynamics*), des scores de confiance simulés, une analyse comportementale par machine learning local et six scénarios animés.

> **Tout est fictif.** Les données sont synthétiques, les prédictions sont étiquetées « simulées », et l'application ne se connecte à aucun réseau, compte ou système de sécurité réel (le backend écoute uniquement sur `127.0.0.1`).

## Lancement rapide

Prérequis : **Python 3.10+**. Node.js 18+ n'est nécessaire que pour reconstruire l'interface (le dossier `frontend/dist` est déjà fourni).

```bash
./start.sh            # Linux / macOS   (Windows : LANCER.bat)
```

ou manuellement :

```bash
pip install -r backend/requirements.txt
python run.py         # -> http://localhost:8000
```

Au premier lancement, tout est prêt : 12 000 événements synthétiques en base SQLite, modèle de démonstration entraîné, jumeau 3D, six scénarios et tableau de bord. Si la base ou le modèle sont absents, ils sont recréés automatiquement.

```bash
make data             # tout régénérer (graine fixe : résultats identiques)
make test             # 34 tests Pytest + 21 tests Vitest
make dev              # mode développement : API (:8000) + Vite (:5173)
```

## Les cinq modules

| Module | Où | Contenu |
|---|---|---|
| A. Jumeau 3D | onglet *Jumeau numérique* | siège, 6 départements, 18 employés, 18 ordinateurs, 4 serveurs, 3 services cloud, point de décision (PDP) ; chaque objet est cliquable |
| B. Simulation de confiance | panneau de détail | score 0–100, jauge animée, 5 composantes (activité, appareil, session, lieu, historique) |
| C. Analyse IA | onglet *Analyse IA* | RandomForest + IsolationForest, importance des variables, matrice de confusion, métriques, tendances, **testeur interactif** |
| D. Scénarios | onglet *Scénarios* | 6 scénarios qui animent le jumeau (impulsion le long du chemin d'accès, anneau d'alerte, caméra qui suit l'employé) |
| E. Tableau de bord | onglet *Tableau de bord* | KPI animés, graphiques interactifs, historique des scénarios, export JSON / CSV / HTML |

Interface bilingue **français / anglais** (bouton FR | EN), adaptée mobile (navigation en bas, scène 3D réduite).

## Comment le score est calculé

Cinq composantes (0–100) pondérées : appareil 26 %, activité 22 %, lieu 20 %, historique 18 %, session 14 %. Principe Zero Trust du « maillon faible » : `score = 0,6 × moyenne pondérée + 0,4 × pire composante`. Décision : ≥ 75 accès accordé · 50–74 vérification renforcée (MFA) · < 50 accès restreint. Détails dans `docs/architecture.md`.

## Structure

```
frontend/     React + TypeScript + Vite + Tailwind + React Three Fiber + Recharts (dist/ = build prêt)
backend/      API FastAPI (app/main.py, app/reporting.py)
datasets/     générateur reproductible (graine 2026) + base SQLite + CSV
models/       entraînement / prédiction scikit-learn + modèle sauvegardé
simulations/  moteur de score, construction du jumeau, 6 scénarios
tests/        Pytest (34 tests)       frontend/src/test/  Vitest (20 tests)
reports/      rapports générés        docs/  architecture, API, tests
```

## English quick start

```bash
pip install -r backend/requirements.txt && python run.py   # http://localhost:8000
```
Preloaded: 12,000 synthetic events, a trained demo model, the 3D twin, six scenarios and the dashboard. UI language switch is in the top-right corner. See `docs/testing.md` for the test guide and expected results.

## Limites assumées

- Jeu de données synthétique : les métriques du modèle (≈ 95 % d'exactitude) décrivent la simulation, pas un système réel.
- Deux colonnes s'ajoutent aux champs demandés : `concurrent_sessions` et `historical_deviation` (nécessaires aux scénarios « sessions multiples » et « dérive progressive »).
