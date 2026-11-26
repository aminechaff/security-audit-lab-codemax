# Analyse du scénario de rançongiciel simulé

## Indicateurs de compromission

| Indicateur | Valeur |
| --- | --- |
| Fichier analysé | `sample-ransom.txt` |
| Empreinte SHA-256 | `5a38aa4e9c987a9af010472de13973319750b8dbb9b8c678aa7ce0d93bba47fa` |
| Extension simulée | `.cybermax` |
| Contact fictif | `cybermax@example.invalid` |
| URL observée | `http://10.40.0.10/c2/checkin` |
| Capture associée | `capture-c2.pcap` — 11 paquets |

La note de rançon et le domaine `.invalid` sont des éléments fictifs créés pour le laboratoire.

## Recommandations

### Prévention

- Conserver des sauvegardes hors ligne et tester régulièrement leur restauration.
- Filtrer les pièces jointes et les liens suspects.
- Maintenir les systèmes et les logiciels à jour.
- Déployer une protection des postes adaptée et supervisée.
- Sensibiliser les utilisateurs aux tentatives de phishing.

### Réponse à incident

1. Isoler immédiatement la machine potentiellement compromise.
2. Préserver les journaux et les captures réseau utiles à l'investigation.
3. Rechercher les IOC sur les autres équipements du périmètre.
4. Bloquer les communications vers les infrastructures malveillantes identifiées.
5. Éradiquer la cause de la compromission avant restauration.
6. Restaurer les systèmes depuis une sauvegarde vérifiée.

## Repères sur les familles de logiciels malveillants

| Famille | Vecteur fréquent | Exemple d'indicateur |
| --- | --- | --- |
| Virus | Exécution ou partage d'un fichier infecté | Empreinte connue, fichier modifié |
| Cheval de Troie | Installation d'un logiciel présenté comme légitime | Processus ou connexion sortante inhabituelle |
| Rançongiciel | Phishing ou exploitation d'une vulnérabilité | Extension anormale, note de rançon |
| Botnet | Compromission initiale puis prise de contrôle distante | Communications régulières vers un serveur C2 |
