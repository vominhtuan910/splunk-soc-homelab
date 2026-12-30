# pfSense 2.7.2 & Snort IDS/IPS Notes

* **Platform:** pfSense 2.7.2 with Snort package
* **Splunk Add-on:** [TA-pfsense](https://github.com/barakat-abweh/ta-pfsense)
* **Target Index:** `lab_realtime_logs`
* **Sourcetypes:** `pfsense:filterlog` (Firewall), `pfsense:snort` (IDS/IPS)

## IDS vs. IPS Test Results

From `05_attack_simulation_and_ips.pdf`:

* **IPS Disabled (IDS Mode):** Snort logs alerts to `pfsense:snort`, while matching packets continue to reach the target (`action: allowed`).
* **IPS Enabled:** Matching traffic is dropped by pfSense based on Snort rules; events appear in `pfsense:filterlog` while downstream Snort alerts for the blocked requests no longer fire.

## CIM Mapping Note

Because `pfsense:snort` does not automatically extract `src` and `dest` in this lab setup, `FIELDALIAS` entries are required in `props.conf` (see [`../splunk/props.conf`](../splunk/props.conf)).
