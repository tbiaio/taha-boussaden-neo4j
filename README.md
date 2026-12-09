# Réseau de transport en commun

Réseau fictif de 13 stations et 3 lignes, réalisé avec Neo4j et Python.

## Modèle de graphe

- Les noeuds `station` représentent les stations.
- Les trois noeuds `line` portent les noms `red`, `green` et `blue`.
- `belongs_to` relie une station à chaque ligne qui la dessert.
- `next_station` relie les stations voisines. Un échangeur est représenté par un seul noeud `station` relié à plusieurs lignes.

![Connexions entre les stations dans Neo4j Browser](docs/images/transit-network.png)

*Les relations `next_station` relient les stations voisines.*

![Lignes rouge, verte et bleue dans Neo4j Browser](docs/images/line-membership.png)

*`belongs_to` relie les stations aux lignes.*

## Exécution en local

Démarrez Neo4j Community Edition en local. Dans son fichier `neo4j.conf`, désactivez l'authentification et gardez le serveur accessible uniquement depuis localhost:

```properties
dbms.security.auth_enabled=false
server.default_listen_address=127.0.0.1
```

Redémarrez Neo4j après cette modification, puis depuis la racine du projet, chargez le réseau :

```bash
cypher-shell -a bolt://127.0.0.1:7687 -d neo4j -f data/seed.cypher
```

Créez ensuite un environnement virtuel Python, installez le pilote et lancez l'application :

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python app.py
```

L'application se connecte sans identifiants, liste les stations, montre leurs connexions directes et trouve un itinéraire entre deux stations.