# 🛡️ MediCloud Santé — Implémentation SMSI ISO/IEC 27001:2022 & SOC Splunk

Projet **End-to-End** combinant la gouvernance **GRC (ISO/IEC 27001:2022, ISO 27005, ISO 27035)** et l'ingénierie de détection **Blue Team / SOC (Splunk Enterprise & MITRE ATT&CK)** appliqué au secteur de la Santé.

## 🎯 Objectifs du Projet
* **Volet GRC :** Définir le périmètre du SMSI, rédiger la PSSI, conduire une analyse de risques (ISO 27005) et établir la Déclaration d'Applicabilité (SoA) pour une plateforme SaaS de dossiers médicaux.
* **Volet Technique SOC :** Déployer un environnement léger sous Docker centralisant les logs d'un serveur de production Santé vers **Splunk** pour traduire chaque contrôle de l'Annexe A en règle de détection vérifiable.

## 📂 Architecture du Dépôt
* `00-Cahier-des-Charges-MediCloud-ISO27001-SOC.pdf` : Cadrage complet, contraintes et feuille de route.
* `01-Gouvernance/` : Périmètre du SMSI (Clauses 4.1–4.3), PSSI (Clause 5.2) et Registre des Risques (Clause 6.1.2).
* `02-Conformite-AnnexeA/` : Déclaration d'Applicabilité ciblée sur 12 contrôles (Clause 6.1.3) et Procédure de Gestion des Incidents (ISO 27035).
* `03-Lab-Technique-SOC/` : Infrastructure `docker-compose.yml` (Splunk + Serveur Santé), script de simulation d'attaques et requêtes SPL mappées sur MITRE ATT&CK.
* `04-Preuves-Audit/` : Matrice de traçabilité d'audit interne (Clause 9.2) reliant les exigences ISO aux preuves Splunk.

## 🚀 Lancer le Lab Technique dans le Cloud (GitHub Codespaces)
1. Ouvrir ce dépôt dans **GitHub Codespaces** (évite toute charge sur votre machine locale).
2. Démarrer l'environnement :
   ```bash
   cd 03-Lab-Technique-SOC
   docker-compose up -d
   ```
3. Générer les événements d'attaque simulés :
   ```bash
   docker exec -it medicloud-prod-sante sh /var/log/medicloud/../simuler-attaques.sh
   ```
4. Accéder à **Splunk Web** sur le port `8000` (`admin` / `MediCloud2026!`) et exécuter les requêtes de `regles-detection/Alertes-Splunk-ISO27001.md`.
