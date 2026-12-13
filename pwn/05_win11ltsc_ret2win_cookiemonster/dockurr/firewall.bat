@echo off

net session >nul 2>&1 || (echo Run as Administrator & exit /b 1)

netsh advfirewall firewall delete rule name="challenge" >nul 2>&1
netsh advfirewall firewall add rule name="challenge" dir=in action=allow protocol=TCP localport=4444

powershell -NoProfile -Command "Add-MpPreference -ExclusionPath 'C:\challenge.exe'"

