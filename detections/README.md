# Detection Rules

All detection rules originate from `reports/06_detection_rules.pdf`.

| Rule | File | Log Sources / Data Model | Core Logic & FP Reduction | MITRE ATT&CK |
| :--- | :--- | :--- | :--- | :--- |
| **UC01 – Off-Hour Login** | [`UC01_off_hour_login.spl`](UC01_off_hour_login.spl) | `WinEventLog` (`EventCode=4624`, `Logon_Type` 2 or 10), `linux_secure` (`Accepted`) / `Authentication` | Checks `strftime(_time, "%H%M")` outside `08:30–17:30` or `strftime(_time, "%u") > 5` (weekends). Filters machine/service accounts (`$`, `system`, `local service`, `network service`, `anonymous logon`, `dwm-`, `umfd-`). | T1078 |
| **UC02 – Multiple Failed Logins** | [`UC02_brute_force_login.spl`](UC02_brute_force_login.spl) | `WinEventLog` (`EventCode=4625`), `linux_secure` (`Failed password`) / `Authentication` (`action="failure"`) | Groups by `span=5m`, `src_ip`, `user`; alerts when `failed_attempts >= 5` to suppress single-typo noise. | T1110 |
| **UC03 – Web Attacks & Snort** | [`UC03_web_attacks_and_snort.spl`](UC03_web_attacks_and_snort.spl) | `apache:access:combined`, `pfsense:snort` / `Web`, `Intrusion_Detection` | Regex `match()` on URLs for SQLi, XSS, Directory Traversal, and Command Injection payloads, correlated with Snort alerts and HTTP status codes. | T1190 |

## Minor Formatting Notes

* In `UC03_web_attacks_and_snort.spl`, PDF text extraction introduced a space inside `&&` (`& &`); this has been restored to `&&`.
* In the `Web` `tstats` query, `summariesonly=true` requires **Data Model Acceleration** to be enabled in Splunk (switch to `summariesonly=false` when testing on unaccelerated data).
