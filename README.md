# Splunk SOC Home Lab

A hands-on enterprise Security Operations Center (SOC) home lab built on **VMware Workstation Pro 25H2** and **Splunk**, covering end-to-end log ingestion, Windows audit policy hardening, CIM parsing/normalization, Data Model acceleration (`tstats`), web attack simulation with **Snort IDS/IPS** on **pfSense**, detection rule engineering, and security monitoring dashboards.

> **Disclaimer:** All attack simulations were executed strictly inside an isolated local lab environment for educational purposes.

---

## Lab Architecture & Environment

* **Hypervisor:** VMware Workstation Pro 25H2
* **SIEM:** Splunk Enterprise (Standalone) — central index: `lab_realtime_logs`

```mermaid
flowchart LR
    K[Kali Linux<br/>Attacker VM<br/>192.168.32.131] -->|Nikto, SQLi, XSS,<br/>Path Traversal, CMDi| FW[pfSense 2.7.2<br/>Firewall + Snort IDS/IPS]
    FW -->|HTTP/Web Traffic| WEB[Ubuntu Server 24.04.4 LTS<br/>Apache + DVWA<br/>172.16.10.100]
    WIN[Windows Server 2022<br/>Audit Policy Enabled]

    FW -->|pfsense:filterlog<br/>pfsense:snort| SPL[Splunk Standalone<br/>index=lab_realtime_logs]
    WEB -->|linux_secure, syslog<br/>apache:access:combined<br/>apache:error| SPL
    WIN -->|WinEventLog| SPL
```

### Components & Log Sources

| Component | OS / Software | Sourcetypes | Splunk Add-on |
| :--- | :--- | :--- | :--- |
| **Firewall & IDS/IPS** | pfSense 2.7.2 + Snort | `pfsense:filterlog`, `pfsense:snort` | [TA-pfsense](https://github.com/barakat-abweh/ta-pfsense) |
| **Web Server** | Ubuntu Server 24.04.4 LTS + DVWA | `linux_secure`, `syslog`, `apache:access:combined`, `apache:error` | [Unix & Linux (833)](https://splunkbase.splunk.com/app/833), [Apache Web Server (3186)](https://splunkbase.splunk.com/app/3186) |
| **Windows Server** | Windows Server 2022 | `WinEventLog` | [Microsoft Windows (742)](https://splunkbase.splunk.com/app/742) |
| **Attacker (Optional)** | Kali Linux (`192.168.32.131`) | N/A (traffic generator) | — |

---

## Repository Structure

```text
splunk-soc-homelab/
├── README.md
├── LICENSE
├── .gitignore
├── configs/
│   ├── pfsense/
│   │   └── README.md                # pfSense 2.7.2 + Snort IDS/IPS notes
│   ├── splunk/
│   │   ├── indexes.conf             # lab_realtime_logs index template
│   │   ├── props.conf               # FIELDALIAS template for CIM normalization
│   │   └── savedsearches.conf       # Alert stanzas for UC01, UC02, UC03
│   └── windows/
│       └── enable_audit_policy.bat  # auditpol script for logon/auth events
├── detections/
│   ├── README.md                    # Use cases, MITRE ATT&CK mapping, FP tuning
│   ├── UC01_off_hour_login.spl
│   ├── UC02_brute_force_login.spl
│   ├── UC03_web_attacks_and_snort.spl
│   └── tstats_data_models.spl       # CIM Data Model tstats queries
├── dashboards/
│   └── README.md                    # Dashboard panel breakdown & recorded metrics
├── docs/
│   ├── attack_simulation_notes.md   # Nikto, SQLi, XSS, Traversal, CMDi & IPS test
│   └── addons_and_references.md     # Official add-on & repo links
├── images/
│   └── README.md                    # Checklist of screenshots to export from PDFs
└── reports/
    ├── README.md                    # Mapping of the 7 practical PDF reports
    ├── 01_log_collection.pdf
    ├── 02_windows_audit_policy.pdf
    ├── 03_parsing_and_cim.pdf
    ├── 04_data_model.pdf
    ├── 05_attack_simulation_and_ips.pdf
    ├── 06_detection_rules.pdf
    └── 07_security_dashboard.pdf
```

---

## Detection Use Cases

All rules support both standard SPL and CIM-accelerated `tstats` queries (see [`detections/`](detections/)).

| ID | Detection Rule | Data Sources / Data Model | Threshold / Logic | MITRE ATT&CK |
| :--- | :--- | :--- | :--- | :--- |
| **UC01** | Off-Hour Login | `WinEventLog` (4624, Type 2/10), `linux_secure` / `Authentication` | Outside `08:30–17:30`, Mon–Fri; excludes system/machine accounts | T1078 (Valid Accounts) |
| **UC02** | Brute Force / Failed Logins | `WinEventLog` (4625), `linux_secure` / `Authentication` | `>= 5` failures per `(src_ip, user)` in `5m` | T1110 (Brute Force) |
| **UC03** | Web Attacks & Snort Alerts | `apache:access:combined`, `pfsense:snort` / `Web`, `Intrusion_Detection` | Regex match on SQLi, XSS, Traversal, CMDi + Snort signatures | T1190 (Exploit Public-Facing App) |

---

## Attack Simulation & Snort IDS vs. IPS Findings

Five attack scenarios were executed from Kali Linux (`192.168.32.131`) against DVWA on Ubuntu Server (`172.16.10.100`):

1. **Web Scanning** (`Nikto`)
2. **SQL Injection (SQLi)**
3. **Reflected Cross-Site Scripting (XSS)**
4. **Path Traversal**
5. **Command Injection**

**Snort IDS vs. IPS Behavior:**

* **IPS Disabled (IDS mode):** Snort raised alerts in `pfsense:snort`, while traffic still passed through (`action: allowed`).
* **IPS Enabled:** pfSense blocked matching attack traffic directly at the firewall perimeter (`pfsense:filterlog`), so downstream Snort attack alerts were suppressed because the traffic was dropped at the edge.

---

## Security Dashboard Snapshot

From `07_security_dashboard.pdf` (exported `2026-12-09 15:58:22 SE Asia Standard Time`):

* **Total Security Events:** `110,146`
* **Total Snort IDS/IPS Alerts:** `1,782`
* **Sections Covered:** Authentication, Firewall (`pfSense`), IDS/IPS (`Snort`), Web Server (`DVWA` / Apache), and combined Security Timeline.
* **Observed HTTP Status Codes:** `200`, `301`, `302`, `400`, `404`, `405`, `417`.
* **Sample Triggered Signatures:** SQLi (`SELECT USER`, generic SQL comments), XSS (`Script tag in URI`), Path Traversal (`/etc/passwd`, `/etc/hosts`, `/etc/shadow`, `/system32/`), Shellshock (`CVE-2014-6271`), Spring Cloud Traversal (`CVE-2020-5410`), PHP RFI & Webshell (`Php.Webshell.DToolPro`), and PHP Injection (`cmd=`).

---

## Practical Setup Summary

1. **Configure Windows Audit Policy** on Windows Server 2022 using [`configs/windows/enable_audit_policy.bat`](configs/windows/enable_audit_policy.bat).
2. **Create Splunk Index** `lab_realtime_logs` using [`configs/splunk/indexes.conf`](configs/splunk/indexes.conf) as reference.
3. **Install Splunk Add-ons** listed in [`docs/addons_and_references.md`](docs/addons_and_references.md) and update Apache sourcetype from `access_combined` to `apache:access:combined`.
4. **Verify `FIELDALIAS` Mappings** in [`configs/splunk/props.conf`](configs/splunk/props.conf) against your raw event fields so `pfsense:snort` (`src`, `dest`) and `apache:access:combined` (`src_ip`, `dest`, `dest_ip`) align with CIM Data Models (`Authentication`, `Intrusion_Detection`, `Network_Traffic`, `Web`).
5. **Deploy Detection Alerts** from [`detections/`](detections/) or [`configs/splunk/savedsearches.conf`](configs/splunk/savedsearches.conf).

---

## References

* [TA-pfsense (GitHub)](https://github.com/barakat-abweh/ta-pfsense)
* [Splunk Add-on for Microsoft Windows (Splunkbase 742)](https://splunkbase.splunk.com/app/742)
* [Splunk Add-on for Unix and Linux (Splunkbase 833)](https://splunkbase.splunk.com/app/833)
* [Splunk Add-on for Apache Web Server (Splunkbase 3186)](https://splunkbase.splunk.com/app/3186)

---

## Author

**Vo Minh Tuan** — Computer Networks & Information Security (HCMUS)  
Portfolio: [vominhtuan910.github.io](https://vominhtuan910.github.io) · GitHub: [@vominhtuan910](https://github.com/vominhtuan910)
