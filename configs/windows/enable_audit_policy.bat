@echo off
REM Enable Windows Advanced Audit Policy subcategories for Authentication monitoring
REM Run as Administrator on Windows Server 2022
REM Source: 02_windows_audit_policy.pdf

auditpol /set /subcategory:"Logon" /success:enable /failure:enable
auditpol /set /subcategory:"Logoff" /success:enable /failure:enable
auditpol /set /subcategory:"Account Lockout" /failure:enable
auditpol /set /subcategory:"Other Logon/Logoff Events" /success:enable /failure:enable
auditpol /set /subcategory:"Credential Validation" /success:enable /failure:enable

echo Audit policy updated successfully. Verify with: auditpol /get /category:"Logon/Logoff","Account Logon"
