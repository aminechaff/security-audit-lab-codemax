# CodeMax — Audit de sécurité en laboratoire

Projet académique d'audit d'une application web volontairement vulnérable dans un environnement Docker isolé. Le travail combine tests de vulnérabilités web, analyse réseau, recherche d'indicateurs de compromission et recommandations de remédiation.

> **Cadre éthique :** toutes les manipulations ont été réalisées sur un laboratoire local prévu à cet effet. N'utilisez jamais ces techniques sur un système sans autorisation explicite.

## Objectifs

- Déployer un laboratoire reproductible autour de DVWA
- Identifier et documenter des vulnérabilités web courantes
- Observer les échanges réseau associés aux scénarios de test
- Analyser des captures PCAP avec TShark
- Relever des indicateurs de compromission dans un scénario simulé
- Proposer des mesures de prévention, de détection et de réponse

## Architecture du laboratoire

```mermaid
flowchart LR
    A[Conteneur d'analyse Debian\n10.40.0.20] -->|Tests autorisés| D[DVWA\n10.40.0.10]
    D -->|Trafic du laboratoire| P[Captures PCAP]
    P --> T[Analyse TShark\nIOC et constats]
    T --> R[Recommandations\nde remédiation]
```

Le port web de DVWA est lié à `127.0.0.1`, ce qui évite de l'exposer directement sur le réseau de la machine hôte.

## Contenu du dépôt

| Élément | Description |
| --- | --- |
| [`docker-compose.yml`](docker-compose.yml) | Déploiement du laboratoire isolé |
| Captures réseau | Non distribuées dans cette version ; leur contenu reste à vérifier |
| [`analyse-ransomware.md`](analyse-ransomware.md) | IOC et recommandations associées au scénario |
| [`demo-xss.js`](demo-xss.js) | Démonstration XSS réalisée dans DVWA |
| [`charge-http.sh`](charge-http.sh) | Génération de trafic HTTP contrôlé |
| [`cves.csv`](cves.csv) | Registre synthétique des observations |
| [`crack/`](crack/) | Échantillons pédagogiques pour l'étude des empreintes de mots de passe |

## Démarrage du laboratoire

### Prérequis

- Docker Engine
- Docker Compose v2
- Un environnement de test isolé

```bash
git clone https://github.com/aminechaff/security-audit-lab-codemax.git
cd security-audit-lab-codemax
docker compose up -d
docker compose ps
```

DVWA devient accessible localement sur `http://127.0.0.1:988`.

Pour arrêter et supprimer les conteneurs :

```bash
docker compose down
```

## Compétences mobilisées

- Docker et segmentation d'un réseau de laboratoire
- Compréhension des risques SQLi et XSS
- Capture et analyse réseau avec PCAP/TShark
- Qualification d'IOC
- Priorisation des remédiations
- Rédaction d'un rapport technique compréhensible

## Limites

- Les observations concernent uniquement DVWA et le scénario pédagogique fourni.
- Ce dépôt ne constitue ni un audit exhaustif ni une validation de conformité.
- Les adresses, domaines et données observés sont fictifs ou réservés au laboratoire.
