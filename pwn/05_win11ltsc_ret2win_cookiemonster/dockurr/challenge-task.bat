@echo off
copy /y "%~dp0challenge-sync.bat" C:\challenge-sync.bat

(
echo @echo off
echo :loop
echo C:\challenge.exe
echo timeout /t 1 ^>nul
echo goto loop
) > C:\run.bat

schtasks /create /tn Challenge /tr C:\run.bat /sc onstart /ru SYSTEM /f
schtasks /create /tn ChallengeSync /tr C:\challenge-sync.bat /sc minute /mo 1 /ru ctf /rp password /rl HIGHEST /f
schtasks /run /tn ChallengeSync
