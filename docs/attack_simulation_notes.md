# Attack Simulation & Snort IPS Verification

Summary documented from `reports/05_attack_simulation_and_ips.pdf` and observed alerts in `reports/07_security_dashboard.pdf`.

## Test Scope

* **Attacker VM (Kali Linux):** `192.168.32.131`
* **Target Web Server (Ubuntu Server 24.04.4 LTS + DVWA):** `172.16.10.100`
* **Security Appliance:** pfSense 2.7.2 + Snort

## Simulated Attacks

1. **Web Scanning** — `Nikto` scan targeting `/DVWA/`
2. **SQL Injection (SQLi)** — Triggered signatures such as `ET WEB_SERVER SELECT USER SQL Injection Attempt in URI` and generic SQL comment injection
3. **Reflected Cross-Site Scripting (XSS)** — Triggered `ET WEB_SERVER Script tag in URI Possible Cross Site Scripting Attempt`
4. **Path Traversal** — Triggered `/etc/passwd`, `/etc/hosts`, `/etc/shadow`, `/system32/`, and `CVE-2020-5410` signatures
5. **Command Injection** — Triggered `cmd.exe`, PHP injection (`cmd=`), Shellshock (`CVE-2014-6271`), and PHP RFI/webshell signatures during scanning/exploitation

## IDS vs. IPS Comparison

| Mode | Observed Result in Splunk |
| :--- | :--- |
| **IPS Disabled (IDS Mode)** | Snort logged alerts in `pfsense:snort`, while traffic was still permitted (`action: allowed`). |
| **IPS Enabled** | pfSense blocked traffic matching Snort signatures at the firewall layer (`pfsense:filterlog`), so downstream Snort attack alerts were no longer generated for those blocked flows. |
