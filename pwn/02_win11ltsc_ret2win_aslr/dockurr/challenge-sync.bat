@echo off
set LOG=\\host.lan\Data\dockurr\update.log
if not exist \\host.lan\Data\challenge.exe exit /b 0
if exist C:\challenge.exe fc /b \\host.lan\Data\challenge.exe C:\challenge.exe >nul && exit /b 0
echo [%date% %time%] challenge.exe changed, restarting >> "%LOG%"
schtasks /end /tn Challenge >> "%LOG%" 2>&1
taskkill /f /im challenge.exe >> "%LOG%" 2>&1
copy /y \\host.lan\Data\challenge.exe C:\challenge.exe >> "%LOG%" 2>&1
schtasks /run /tn Challenge >> "%LOG%" 2>&1
