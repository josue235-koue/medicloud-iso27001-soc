# Déclaration d'Applicabilité (SoA) — ISO/IEC 27001:2022

**Organisme :** MediCloud Santé | **Version :** 1.0 | **Référence :** Clause 6.1.3

## 1. Objectif du document
La Déclaration d'Applicabilité (Statement of Applicability — SoA) liste les mesures de sécurité de l'Annexe A retenues pour couvrir les risques identifiés dans `03-Analyse-Risques.md` et précise leur mode de mise en œuvre technique ou organisationnel.

## 2. Sélection des 12 Contrôles Prioritaires (Annexe A)

| ID Contrôle | Intitulé (ISO 27001:2022) | Applicable | Justification (Risque / Exigence) | Mise en œuvre & Preuve attendue |
| :--- | :--- | :---: | :--- | :--- |
| **A.5.1** | Politiques de sécurité de l'information | **Oui** | Exigence légale et cadrage global (Clause 5.2). | PSSI approuvée (`02-Politique-Securite.md`). |
| **A.5.9** | Inventaire des informations et autres actifs associés | **Oui** | Nécessaire pour identifier les serveurs hébergeant les dossiers patients. | Registre des actifs critiques (Serveur Santé, Base Patients, Splunk). |
| **A.5.15** | Contrôle d'accès | **Oui** | Risque RSK-01 (Exfiltration dossiers patients). | Restriction stricte des accès SSH et base de données par rôle. |
| **A.5.18** | Droits d'accès | **Oui** | Risque RSK-01 (Compromission compte privilégié). | Principe du moindre privilège et revue des comptes `sudo`/`root`. |
| **A.5.24** | Planification et préparation de la gestion des incidents | **Oui** | Risque RSK-02 (Ransomware) & notification RGPD 72h. | Procédure formalisée (`Procedure-Gestion-Incidents.md`). |
| **A.5.25** | Évaluation et décision sur les événements de sécurité | **Oui** | Qualification des alertes remontées par le SOC. | Règles de corrélation et niveaux de sévérité dans Splunk. |
| **A.5.26** | Réponse aux incidents de sécurité de l'information | **Oui** | Contention rapide en cas d'intrusion ou brute-force. | Playbooks de réponse (blocage IP, révocation session). |
| **A.8.5** | Authentification sécurisée | **Oui** | Risques RSK-01 et RSK-03 (Brute-force SSH/API). | Authentification par clé SSH, blocage après échecs, alerte Splunk. |
| **A.8.8** | Gestion des vulnérabilités techniques | **Oui** | Risques RSK-02 et RSK-05 (Exploitation faille web). | Veille de sécurité et mises à jour régulières des conteneurs/OS. |
| **A.8.13** | Sauvegarde des informations | **Oui** | Risque RSK-02 (Ransomware sur données patients). | Sauvegardes chiffrées et isolées testées périodiquement. |
| **A.8.15** | Journalisation | **Oui** | Risques RSK-03 et RSK-04 (Traçabilité médicale & audit). | Centralisation en temps réel des logs Linux/Auth vers **Splunk**. |
| **A.8.16** | Surveillance des activités | **Oui** | Risques RSK-01, RSK-03, RSK-04 (Détection d'anomalies). | 5 alertes actives dans Splunk mappées sur MITRE ATT&CK. |
