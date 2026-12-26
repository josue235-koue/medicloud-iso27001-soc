# Procédure de Gestion des Incidents de Sécurité (ISO 27035)

**Contrôles couverts :** A.5.24, A.5.25, A.5.26, A.5.28 | **Organisme :** MediCloud Santé

## 1. Objectif
Définir les étapes de détection, d'analyse, de confinement et de clôture lors d'un événement de sécurité affectant la plateforme *MediCloud Santé*.

## 2. Classification des Niveaux de Sévérité

| Niveau | Délai de prise en charge | Exemples de scénarios |
| :--- | :---: | :--- |
| **P1 — Critique** | **< 15 min** | Exfiltration de dossiers patients, chiffrement ransomware, compromission compte `root`. |
| **P2 — Élevé** | **< 1 heure** | Attaque par force brute réussie, élévation de privilèges (`sudo` suspect), arrêt du service de logs. |
| **P3 — Moyen** | **< 4 heures** | Tentatives multiples d'échecs de connexion bloquées, scan de vulnérabilités externe. |

## 3. Workflow Opérationnel SOC (5 Étapes)
1. **Détection & Alerte (Splunk) :** Une règle SPL déclenche une alerte dans le tableau de bord SOC.
2. **Triage & Qualification (A.5.25) :** L'analyste SOC vérifie l'authenticité de l'alerte (vrai positif vs faux positif) et attribue la priorité (P1 à P3).
3. **Contention & Éradication (A.5.26) :** Isolation de l'hôte compromis, blocage de l'adresse IP source, révocation des jetons ou comptes compromis.
4. **Collecte des Preuves (A.5.28) :** Export horodaté des événements bruts depuis Splunk (`CSV`/`JSON`) pour préserver la chaîne de traçabilité.
5. **Notification & Post-Mortem :** Si des données de santé sont impactées, notification à l'autorité de contrôle sous **72 heures** (RGPD) et mise à jour des règles Splunk.
