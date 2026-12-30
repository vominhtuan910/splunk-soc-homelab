# Splunk Add-ons & References

Reference links documented in `reports/01_log_collection.pdf`:

* **TA-pfsense (GitHub):** <https://github.com/barakat-abweh/ta-pfsense>
* **Splunk Add-on for Microsoft Windows (App ID 742):** <https://splunkbase.splunk.com/app/742>
* **Splunk Add-on for Unix and Linux (App ID 833):** <https://splunkbase.splunk.com/app/833>
* **Splunk Add-on for Apache Web Server (App ID 3186):** <https://splunkbase.splunk.com/app/3186>

## Note on Sourcetype Adjustment

During the Parsing & CIM phase (`reports/03_parsing_and_cim.pdf`), Apache access logs were switched from `access_combined` to `apache:access:combined` to match the Splunk Add-on for Apache Web Server / CIM Web Data Model expectations.
