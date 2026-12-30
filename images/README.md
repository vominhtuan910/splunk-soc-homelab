# Screenshots Checklist

GitHub renders PNG/JPG images directly inside `README.md`, whereas screenshots embedded inside PDF files are not shown inline. Export key screenshots from the PDFs in `reports/` into this folder:

* `01_lab_topology.png` — Network architecture diagram (from `01_log_collection.pdf`)
* `02_log_ingestion.png` — Splunk sourcetypes overview for `lab_realtime_logs`
* `03_windows_audit.png` — Windows Event Log samples (4624, 4625, logoff, RDP)
* `04_cim_fieldalias.png` — `FIELDALIAS` configuration for `pfsense:snort` and `apache:access:combined`
* `05_snort_ids_vs_ips.png` — Side-by-side comparison before and after enabling Snort IPS
* `06_detection_alerts.png` — Saved alerts for UC01, UC02, and UC03
* `07_security_dashboard.png` — Full dashboard overview (sanitize personal usernames/hostnames first!)

### Public GitHub Sanitization Checklist

Before uploading screenshots or `07_security_dashboard.pdf` to a public repo, blur or redact:
* Personal usernames or handles (e.g., `vominhtuan`, `twthunter`) if you prefer anonymity.
* Older Windows hostnames unrelated to the main lab scenario (check `Off-hour Login`, `Top Source IP`, and `Top Destination IP` panels).
