# Règles de Détection Splunk (SPL) — Mappées ISO/IEC 27001:2022 & MITRE ATT&CK

## Règle 1 : Détection d'attaque par Force Brute SSH
* **Contrôle ISO 27001 :** A.8.5 (Authentification sécurisée) & A.8.16 (Surveillance)
* **Risque couvert :** RSK-03 | **MITRE ATT&CK :** T1110 (Brute Force)
```spl
source="/var/log/medicloud/auth.log" "Failed password"
| rex "from (?<src_ip>\d+\.\d+\.\d+\.\d+)"
| stats count as tentatives by src_ip, host
| where tentatives >= 5
| eval severite="P2 - Eleve", controle_iso="A.8.5 / A.8.16"
```

## Règle 2 : Élévation de privilèges non autorisée (sudo / root)
* **Contrôle ISO 27001 :** A.5.18 (Droits d'accès) & A.8.16
* **Risque couvert :** RSK-01 | **MITRE ATT&CK :** T1548.003 (Sudo and Sudo Caching)
```spl
source="/var/log/medicloud/auth.log" "sudo:" "USER=root"
| rex "sudo:\s+(?<utilisateur>\w+).*COMMAND=(?<commande>.*)"
| table _time, host, utilisateur, commande
| eval severite="P1 - Critique", controle_iso="A.5.18 / A.8.16"
```

## Règle 3 : Exfiltration anormale de dossiers médicaux (Volume excessif)
* **Contrôle ISO 27001 :** A.5.15 (Contrôle d'accès) & A.8.16
* **Risque couvert :** RSK-01 | **MITRE ATT&CK :** T1530 (Data from Cloud Storage / Repository)
```spl
source="/var/log/medicloud/patients-api.log" action="EXPORT_DOSSIER_PATIENT"
| stats count as dossiers_exportes, values(ip) as source_ip by user
| where dossiers_exportes > 10
| eval severite="P1 - Critique", controle_iso="A.5.15 / A.8.16"
```

## Règle 4 : Tentative d'effacement ou d'altération des journaux d'audit
* **Contrôle ISO 27001 :** A.8.15 (Journalisation) & A.8.17
* **Risque couvert :** RSK-04 | **MITRE ATT&CK :** T1070.002 (Clear Linux or Mac System Logs)
```spl
source="/var/log/medicloud/auth.log" ("rm -rf /var/log" OR "truncate" OR "echo >")
| table _time, host, _raw
| eval severite="P1 - Critique", controle_iso="A.8.15"
```
