# Définition du Périmètre du SMSI — MediCloud Santé

## 1. Contexte de l'organisme (Clause 4.1)
**MediCloud Santé** est un éditeur SaaS proposant une plateforme de téléconsultation et de gestion de dossiers médicaux partagés à destination de 120 cliniques et cabinets médicaux.
* **Enjeux internes :** Croissance rapide de l'équipe technique (50 collaborateurs), nécessité de structurer la gestion des accès et d'industrialiser la surveillance des systèmes.
* **Enjeux externes :** Recrudescence des attaques par rançongiciel dans le secteur de la santé, exigences réglementaires strictes (RGPD - données sensibles Art. 9, secret médical, disponibilité critique).

## 2. Parties intéressées et exigences (Clause 4.2)

| Partie intéressée | Exigences principales |
| :--- | :--- |
| **Patients** | Confidentialité absolue de leur dossier médical, disponibilité de l'accès aux téléconsultations. |
| **Cliniques & Médecins** | Continuité de service (SLA 99,9 %), intégrité des prescriptions et comptes rendus médicaux. |
| **Autorités de contrôle** | Conformité RGPD, traçabilité stricte des accès aux données de santé, notification des violations sous 72h. |
| **Direction Générale** | Maîtrise des risques cyber, protection de la réputation et certification ISO/IEC 27001:2022. |

## 3. Périmètre du SMSI (Clause 4.3)
Le Système de Management de la Sécurité de l'Information (SMSI) couvre l'ensemble des activités de **conception, développement, hébergement, maintenance et support** de la plateforme *MediCloud*.

* **Périmètre organisationnel :** Directions Technique (DevOps, Développement), Sécurité (SOC/GRC), Support Client et Ressources Humaines.
* **Périmètre technique :**
  * Les serveurs de production hébergeant l'application web et les bases de données patients.
  * Les postes de travail des administrateurs et développeurs.
  * L'infrastructure de collecte des journaux et de détection (**SIEM Splunk**).
* **Exclusions :** Les infrastructures informatiques locales des cliniques clientes (gérés sous leur propre responsabilité).
