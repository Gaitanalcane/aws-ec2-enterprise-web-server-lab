# Enterprise Infrastructure Monitoring Lab

## 1. Présentation du projet

Ce projet consiste à construire une infrastructure locale de supervision basée sur Docker, Prometheus, cAdvisor et Grafana.

L'objectif est de collecter, centraliser et visualiser les métriques système afin de comprendre comment surveiller une infrastructure dans un environnement DevOps.

**Environnement :** Docker Desktop, WSL2 Ubuntu 24.04 et Windows.

**Déploiement :** 100 % local. Aucun service AWS payant n'est utilisé.

## 2. Architecture technique

| Composant | Rôle |
| --- | --- |
| Docker | Exécution des conteneurs |
| Docker Compose | Déploiement de Prometheus et cAdvisor |
| Prometheus | Collecte et stockage des métriques |
| cAdvisor | Exposition des métriques système et cgroups |
| Grafana | Visualisation et tableaux de bord |

**Organisation du déploiement :**

- Prometheus et cAdvisor sont gérés par `docker-compose.yml`.
- Grafana est lancé séparément dans un conteneur Docker.

### Communication réseau

- Prometheus : `127.0.0.1:9091` sur l'hôte, port interne `9090`.
- Grafana : `127.0.0.1:3000` sur l'hôte.
- cAdvisor : port interne Docker `8080`, sans publication sur l'hôte.
- Prometheus communique avec cAdvisor via `cadvisor:8080`.
- Grafana communique avec Prometheus via `prometheus:9090`.

## 3. Architecture réseau

```text
                 WINDOWS / WSL2
                       |
          +------------+------------+
          |                         |
     localhost:9091           localhost:3000
          |                         |
          v                         v
    +-------------+           +-------------+
    | Prometheus  |<----------|   Grafana   |
    |   :9090     |           |    :3000    |
    +------+------+           +-------------+
           |
           | Docker DNS
           | cadvisor:8080
           v
    +-------------+
    |   cAdvisor  |
    |    :8080    |
    +-------------+
```

Les trois conteneurs sont connectés au réseau Docker `monitoring-lab_default`.

**Réseau vérifié :**

- Driver : `bridge`
- Sous-réseau : `172.21.0.0/16`
- Passerelle : `172.21.0.1`

Adresses observées lors de l'inspection :

- Prometheus : `172.21.0.2`
- cAdvisor : `172.21.0.3`
- Grafana : `172.21.0.4`

Ces adresses IP sont dynamiques et peuvent changer lors de la recréation des conteneurs.

## 4. Configuration Prometheus

Le fichier `prometheus/prometheus.yml` utilise un intervalle de collecte de 15 secondes.

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets: ["localhost:9090"]

  - job_name: "cadvisor"
    static_configs:
      - targets: ["cadvisor:8080"]
```

## 5. Tableaux de bord Grafana

Un tableau de bord intitulé **Enterprise Infrastructure Monitoring** a été créé.

Métriques configurées :

**System Memory Usage (MiB)**.

```promql
container_memory_working_set_bytes{id="/"} / 1024 / 1024
```

**System CPU Usage (%)**.

```promql
rate(container_cpu_usage_seconds_total{id="/"}[5m]) * 100
```

### Captures d'écran

**État des cibles Prometheus**.

![Prometheus Targets](screenshots/prometheus-targets.png)

**Tableau de bord Grafana**.

![Grafana Dashboard](screenshots/grafana-dashboard.png)

## 6. Sécurité réseau

Les mesures mises en œuvre comprennent :

- Publication des interfaces Prometheus et Grafana uniquement sur `127.0.0.1`.
- Suppression de la publication du port hôte de cAdvisor.
- Utilisation du réseau Docker pour les communications internes.
- Conservation des ports Jenkins et SonarQube sur localhost.

**Vérification des ports publiés**.

![Docker Published Ports](screenshots/docker-network-ports.png)

**Point de vigilance :** le montage du socket Docker utilisé dans la configuration cAdvisor nécessite encore une analyse de sécurité. Le suffixe `:ro` protège le montage du système de fichiers, mais ne garantit pas que les opérations de l'API Docker soient en lecture seule.

## 7. Tests et validation

La configuration Docker Compose a été validée :

```bash
docker compose config --quiet
```

Les conteneurs ont été vérifiés :

```bash
docker ps --format 'table {{.Names}}\t{{.Ports}}'
```

Les cibles Prometheus ont été contrôlées :

```bash
curl -s http://localhost:9091/api/v1/targets
```

Résultats obtenus :

- Prometheus : UP
- cAdvisor : UP
- Grafana : connexion à Prometheus réussie.
- Réseau Docker : les trois conteneurs sont connectés au même réseau.

## 8. Limites et améliorations futures

Dans l'environnement Docker Desktop actuel, cAdvisor expose principalement des métriques système/cgroups. La collecte des métriques individuelles de Jenkins, SonarQube et des autres conteneurs reste à améliorer.

Améliorations envisagées :

- Étudier une architecture sécurisée de collecte des métriques Docker.
- Ajouter la supervision individuelle des conteneurs.
- Améliorer les alertes Prometheus.
- Étudier Alertmanager.
- Ajouter des tableaux de bord avancés Grafana.

## 9. Compétences développées

- Docker et Docker Compose
- Architecture réseau des conteneurs
- Prometheus et PromQL
- Grafana et visualisation des métriques
- cAdvisor
- Sécurisation des ports réseau
- Diagnostic et dépannage
- Observabilité et monitoring

## 10. Conclusion

Ce laboratoire constitue une première étape vers la mise en place d'une infrastructure de monitoring inspirée des environnements d'entreprise.

Il permet de comprendre les principes fondamentaux de l'observabilité et de la supervision dans un environnement DevOps.
