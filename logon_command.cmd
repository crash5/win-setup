REM Disable SmartScreen
reg add HKLM\SOFTWARE\Policies\Microsoft\Windows\System /v EnableSmartScreen /t REG_DWORD /d "0" /f
reg add HKLM\SOFTWARE\Policies\Microsoft\Windows\MicrosoftEdge\PhishingFilter /v EnabledV9 /t REG_DWORD /d "0" /f

REM Open shared folder in Explorer
explorer.exe C:\Users\WDAGUtilityAccount\Desktop\vmshared

REM Add static dns server in case windows firewall blocks the computer's ICS
cmd.exe /c netsh interface ipv4 set dnsservers "Ethernet" static 1.1.1.1 primary
