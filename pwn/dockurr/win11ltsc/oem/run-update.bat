@echo off
set SRC=\\host.lan\Data\dockurr
set CACHE=C:\update-cache
set LOG=\\host.lan\Data\dockurr\update.log
set FILES=update.bat challenge-task.bat challenge-sync.bat firewall.bat
if not exist "%SRC%\update.bat" exit /b 0
if not exist "%CACHE%" mkdir "%CACHE%"
set CHANGED=0
for %%F in (%FILES%) do (
  if exist "%SRC%\%%F" (
    if not exist "%CACHE%\%%F" (
      set CHANGED=1
    ) else (
      fc /b "%SRC%\%%F" "%CACHE%\%%F" >nul || set CHANGED=1
    )
  )
)
if "%CHANGED%"=="0" exit /b 0
for %%F in (%FILES%) do if exist "%SRC%\%%F" copy /y "%SRC%\%%F" "%CACHE%\%%F" >nul
echo [%date% %time%] running update >> "%LOG%"
call "%CACHE%\update.bat" >> "%LOG%" 2>&1

