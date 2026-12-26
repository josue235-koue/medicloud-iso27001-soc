#!/bin/sh
# Script de simulation d incidents de securite - MediCloud Sante
LOG_AUTH="/var/log/medicloud/auth.log"
LOG_API="/var/log/medicloud/patients-api.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "[1/4] Simulation attaque Brute-Force SSH (RSK-03 / A.8.5)..."
for i in 1 2 3 4 5 6; do
  echo "$DATE prod-dossiers-patients sshd[102$i]: Failed password for invalid user admin from 185.220.101.45 port 442$i ssh2" >> $LOG_AUTH
done

echo "[2/4] Simulation Elevation de Privileges sudo (RSK-01 / A.5.18)..."
echo "$DATE prod-dossiers-patients sudo: dev_junior : TTY=pts/0 ; PWD=/home/dev_junior ; USER=root ; COMMAND=/bin/cat /etc/shadow" >> $LOG_AUTH

echo "[3/4] Simulation Exfiltration massive de Dossiers Patients (RSK-01 / A.8.16)..."
for i in $(seq 1 15); do
  echo "$DATE status=200 user=dr_martin_ext ip=91.132.44.12 action=EXPORT_DOSSIER_PATIENT patient_id=PAT-90$i" >> $LOG_API
done

echo "[4/4] Simulation Tentative de suppression des journaux (RSK-04 / A.8.15)..."
echo "$DATE prod-dossiers-patients bash[2099]: COMMAND=/usr/bin/rm -rf /var/log/medicloud/auth.log" >> $LOG_AUTH

echo "Simulation terminee. Les logs sont prets pour ingestion dans Splunk."
