@echo off
copy /y C:\OEM\run-update.bat C:\run-update.bat
schtasks /create /tn "UpdateEnvironment" /sc minute /mo 1 /ru ctf /rp password /rl HIGHEST /tr "C:\run-update.bat" /f
