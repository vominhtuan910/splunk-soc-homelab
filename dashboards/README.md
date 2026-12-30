# Security Dashboard Overview

Summary of the exported dashboard in [reports/07_security_dashboard.pdf](../reports/07_security_dashboard.pdf) (timestamp: `2026-12-09 15:58:22 SE Asia Standard Time`).

## Key Snapshot Metrics

* **Total Security Events:** `110,146`
* **Total Snort IDS/IPS Alerts:** `1,782`

## Dashboard Panels

| Section | Panels | Notes |
| :--- | :--- | :--- |
| **Overview** | Total Security Event | Single-value KPI (`110,146`) |
| **Authentication** | Successful/Failed Login, Failed Login by User, Failed Login by Source IP, Off-hour Login | Highlights interactive/RDP logons on weekends/off-hours and failed auth attempts |
| **Firewall** | Top Source IP, Top Destination IP, Firewall Allow/Deny, Network Traffic | Protocols/ports seen include `UDP/138`, `TCP/80`, `UDP/123`, `UDP/53`, `TCP/22`, `UDP/3702`, `UDP/3390`, `UDP/547`, `UDP/5353` |
| **IDS/IPS Snort** | Total IDS/IPS Alert, Top IDS/IPS Signature, IDS/IPS Severity | Single-value KPI (`1,782`); severity breakdown (`high`, `medium`, `Null`) |
| **Web Server** | Web Request (timechart), HTTP Status, Top URL, Web Attack Detection | HTTP statuses: `200`, `301`, `302`, `400`, `404`, `405`, `417`; `/DVWA/` endpoints & Snort alerts |
| **Security Timeline** | Multi-category Security Timeline | Event distribution across `Auth`, `Firewall`, `IDS`, `Web`, `Other` |

## Optional Polish Before Exporting XML

* Export the Splunk Simple XML or Dashboard Studio JSON from your lab VM into this directory (e.g., `security_dashboard.xml`).
* Consider renaming column aliases such as `f_user`, `f_src`, `f_dest` and filtering Windows SIDs (e.g., `S-1-5-18`) from the Firewall `Top Source IP` panel.
