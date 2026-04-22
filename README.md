# SOC Home Lab — Threat Detection & Incident Response

![Wazuh](https://img.shields.io/badge/SIEM-Wazuh_4.7-blue)
![Sysmon](https://img.shields.io/badge/EDR-Sysmon-orange)
![Suricata](https://img.shields.io/badge/IDS-Suricata-red)
![MITRE](https://img.shields.io/badge/Framework-MITRE_ATT%26CK-yellow)
![Platform](https://img.shields.io/badge/Platform-Windows_11_+_Kali-green)

A fully functional SOC home lab built to practice real-world threat detection,
log analysis, and incident response using industry-standard tools.

---

## Lab Architecture

| Windows 11 VM (192.168.1.150) | ↔ Logs ↔ | Kali Linux (192.168.1.100) |
|------------------------------|----------|-----------------------------|
| Sysmon                       |          | Wazuh SIEM 4.7              |
| Wazuh Agent 4.7              |          | Suricata IDS                |
| Windows Defender             |          | Attack Simulation           |

---

## Tools Used

| Tool | Purpose |
|---|---|
| Wazuh 4.7 | SIEM — log collection, correlation, alerting |
| Sysmon (SwiftOnSecurity config) | Windows endpoint telemetry |
| Suricata | Network intrusion detection |
| Hydra | Brute force attack simulation |
| Nmap | Network reconnaissance simulation |
| PowerShell | Forensic investigation and IR scripting |

---

## Attack Simulations & Detections

| Attack | Tool | MITRE ID | Wazuh Rule | Severity |
|---|---|---|---|---|
| Network scan | Nmap | T1046 | 4151 | High (10) |
| Brute force | Hydra | T1110.001 | 18152 | High (10) |
| Registry persistence | PowerShell | T1547.001 | Custom 100001 | High |
| Scheduled task | schtasks | T1053.005 | Custom 100002 | High |
| Log clearing | wevtutil | T1070.001 | 60103 | Critical (15) |
| PowerShell encoded | PowerShell | T1059.001 | Custom 100003 | High |

---

## Screenshots

### Wazuh Agent Active
<img width="1915" height="861" alt="wazuh-agent-active" src="https://github.com/user-attachments/assets/8321a98b-419c-4618-87ea-88d1267d1e13" />


### Security Alerts Detected
<img width="1918" height="882" alt="wazuh-alerts" src="https://github.com/user-attachments/assets/079dfb31-beb8-4d43-936e-e0252a8b67f0" />


### Alert Detail View
<img width="1891" height="869" alt="Firewall Drop" src="https://github.com/user-attachments/assets/d2a13560-93ca-4829-8008-4db57e1308c6" />


---

## 📁 Project Structure

- cybersecurity/
  - README.md
  - screenshots/
    - wazuh-agent-active.png
    - wazuh-alerts.png
    - alert-detail.png
  - scripts/
    - kali/
      - soc_monitor.sh
    - windows/
      - log_checker.sh
  - windows/
    - soc_hunter.ps1
  - IR_triage.ps1
  - rules/
    - local_rules.xml
  - reports/
    - IR_Report_001.txt
  - incident_report.txt
  - attack_lab/
    - technique_map.txt
  - docs/
    - setup-guide.md
    - notes.txt

---

## Scripts

### Kali Linux
- `soc_monitor.sh` — monitors auth logs, detects brute force, tracks top attacking IPs
- `windows_log_checker.sh` — Windows Event ID reference checker

### Windows PowerShell
- `soc_hunter.ps1` — Sysmon event parser, threat hunting across Event IDs 1, 3, 22
- `IR_triage.ps1` — full IR triage covering users, processes, network, persistence

---

## Custom Wazuh Detection Rules

Located in `rules/local_rules.xml`:

| Rule ID | Description | MITRE |
|---|---|---|
| 100001 | Office app spawning shell process | T1566.001 |
| 100002 | PowerShell encoded command detected | T1059.001 |
| 100003 | Process executed from temp directory | T1059 |
| 100004 | Windows audit log cleared — CRITICAL | T1070.001 |

---

## MITRE ATT&CK Coverage

| Tactic | Technique | Detection Source |
|---|---|---|
| Reconnaissance | T1046 — Network Scanning | Firewall logs + Suricata |
| Initial Access | T1078 — Valid Accounts | Windows Event 4624/4625 |
| Execution | T1059.001 — PowerShell | Sysmon Event ID 1 |
| Persistence | T1547.001 — Registry Run Key | Sysmon Event ID 13 |
| Persistence | T1053.005 — Scheduled Task | Windows Event 4698 |
| Defense Evasion | T1070.001 — Log Clearing | Wazuh Rule 60103 |
| Credential Access | T1110.001 — Brute Force | Windows Event 4625 |

---

## Incident Response Reports

- `reports/IR_Report_001.txt` — Attack simulation case 001
- `reports/incident_report.txt` — Live IR triage output

---

## Skills Demonstrated

- SIEM deployment and configuration (Wazuh 4.7)
- Windows endpoint detection engineering (Sysmon)
- Network intrusion detection (Suricata)
- Windows forensic investigation (PowerShell)
- Linux log analysis and monitoring (Bash)
- MITRE ATT&CK framework mapping
- Incident response process and documentation
- Custom Wazuh detection rule authoring
- Attack simulation and purple team approach

---

## Setup Guide

Full step-by-step lab replication instructions in [docs/setup-guide.md](docs/setup-guide.md)

---

## Author

**Prince** | IT Executive → SOC Analyst
Defensive Security · Threat Detection · Incident Response
GitHub: [Prince-144](https://github.com/Prince-144)
