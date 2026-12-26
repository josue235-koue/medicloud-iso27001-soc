# Appréciation et Traitement des Risques (Méthode ISO 27005)

## 1. Grille d'évaluation
* **Vraisemblance (V) :** 1 (Faible) à 4 (Très élevée)
* **Impact (I) :** 1 (Mineur) à 4 (Critique — violation du secret médical ou interruption vitale du service)
* **Niveau de Risque (R = V × I) :** Critique (12-16) | Élevé (8-9) | Modéré (4-6) | Faible (1-3)

## 2. Registre des 5 Scénarios de Risques Critiques

| ID | Actif cible | Menace & Scénario | V | I | Score | Option de traitement | Contrôles Annexe A associés |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- | :--- |
| **RSK-01** | Base de données Patients | Exfiltration massive de dossiers médicaux suite à une compromission d'un compte privilégié. | 3 | 4 | **12 (Critique)** | **Réduire** | A.5.15, A.5.18, A.8.5, A.8.16 |
| **RSK-02** | Serveurs de Production | Chiffrement des serveurs par rançongiciel (Ransomware) bloquant les téléconsultations. | 3 | 4 | **12 (Critique)** | **Réduire** | A.8.7, A.8.8, A.8.13, A.5.24 |
| **RSK-03** | Portail & SSH Serveurs | Attaque par force brute sur les accès d'administration ou l'API médecins. | 4 | 3 | **12 (Critique)** | **Réduire** | A.8.5, A.8.15, A.8.16 |
| **RSK-04** | Journaux système (Logs) | Suppression ou altération des logs par un attaquant pour masquer ses traces. | 2 | 4 | **8 (Élevé)** | **Réduire** | A.8.15, A.8.17 |
| **RSK-05** | Application Web SaaS | Exploitation d'une vulnérabilité critique non corrigée sur le serveur web. | 3 | 3 | **9 (Élevé)** | **Réduire** | A.8.8, A.8.25, A.8.28 |
