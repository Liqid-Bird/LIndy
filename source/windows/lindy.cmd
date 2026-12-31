@echo off
rem LIndy unter Windows bauen - holt lindy.ps1 aus der neuesten Downloads\lindy_v2*.zip und startet es.
rem   lindy              bauen + auf GitHub veroeffentlichen
rem   lindy -np          nur bauen
rem   lindy --handy      zusaetzlich per USB aufs Handy
rem   lindy --push       zuletzt gebaute APK hochladen
rem   lindy --behalten   Werkzeuge fuer den naechsten Build behalten
rem   lindy --aufraeumen behaltene Werkzeuge loeschen
setlocal
set "DL=%USERPROFILE%\Downloads"
set "ZIP="
for /f "delims=" %%F in ('dir /b /a-d /o-d "%DL%\lindy_v2*.zip" 2^>nul') do if not defined ZIP set "ZIP=%DL%\%%F"
if not defined ZIP (
  echo FEHLER: keine lindy_v2.zip in %DL% gefunden.
  set "RC=1"
  goto :ende
)
set "T=%TEMP%\lindy-start"
if exist "%T%" rd /s /q "%T%"
mkdir "%T%"
"%SystemRoot%\System32\tar.exe" -xf "%ZIP%" -C "%T%" lindy/windows
if errorlevel 1 (
  echo FEHLER: lindy\windows fehlt in %ZIP%
  set "RC=1"
  goto :ende
)
set "LINDY_ZIP=%ZIP%"
powershell -NoProfile -ExecutionPolicy Bypass -File "%T%\lindy\windows\lindy.ps1" %*
set "RC=%ERRORLEVEL%"
rd /s /q "%T%" 2>nul
:ende
exit /b %RC%
