@echo off
netsh advfirewall firewall delete rule name="challenge" >nul 2>&1
netsh advfirewall firewall add rule name="challenge" dir=in action=allow protocol=TCP localport=4444
