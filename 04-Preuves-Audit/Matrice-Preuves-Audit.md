# Matrice de Traçabilité et Preuves d'Audit Interne (Clause 9.2)

**Organisme :** MediCloud Santé | **Référentiel :** ISO/IEC 27001:2022 | **SIEM :** Splunk Enterprise

## 1. Synthèse de l'Audit Interne
Cet audit vérifie l'efficacité opérationnelle des contrôles techniques de l'Annexe A en confrontant les exigences documentaires aux détections réelles générées dans **Splunk**.

## 2. Matrice Contrôles ISO 27001 ↔ Preuves Techniques Splunk

| Contrôle ISO 27001 | Exigence du contrôle | Scénario de test simulé | Règle Splunk associée | Statut Audit | Preuve attendue (`captures-splunk/`) |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **A.5.15** Contrôle d'accès | Restreindre l'accès aux données médicales sensibles. | Export massif de 15 dossiers patients via API (`dr_martin_ext`). | Règle 3 (`EXPORT_DOSSIER_PATIENT`) | **Conforme** | `03-alerte-exfiltration-patients.png` |
| **A.5.18** Droits d'accès | Surveiller et limiter l'usage des privilèges `root`. | Exécution de `sudo cat /etc/shadow` par `dev_junior`. | Règle 2 (`sudo` + `USER=root`) | **Conforme** | `02-alerte-elevation-privileges.png` |
| **A.5.24 – A.5.26** Gestion des incidents | Détecter, qualifier et contenir rapidement les incidents. | Déclenchement d'alertes P1/P2 avec attribution de sévérité. | Toutes les règles SPL | **Conforme** | `05-dashboard-soc-medicloud.png` |
| **A.8.5** Authentification sécurisée | Détecter les tentatives d'accès par force brute. | 6 échecs de connexion SSH depuis `185.220.101.45`. | Règle 1 (`Failed password >= 5`) | **Conforme** | `01-alerte-bruteforce-ssh.png` |
| **A.8.15** Journalisation | Centraliser les logs et protéger leur intégrité. | Tentative de suppression de `auth.log` via `rm -rf`. | Règle 4 (`rm -rf /var/log`) | **Conforme** | `04-alerte-suppression-logs.png` |
| **A.8.16** Surveillance des activités | Superviser les réseaux et systèmes pour détecter les anomalies. | Corrélation temps réel sur les index `auth.log` et `patients-api.log`. | Règles 1 à 4 | **Conforme** | Tableau de bord Splunk actif |
