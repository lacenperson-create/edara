@echo off
rem Ouvre le Surveillant Général dans une fenêtre d'application (sans barre d'adresse)
set "URL=file:///%~dp0index.html"
set "URL=%URL:\=/%"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%EDGE%" (start "" "%EDGE%" --app="%URL%") else if exist "%CHROME%" (start "" "%CHROME%" --app="%URL%") else (start "" "%URL%")
