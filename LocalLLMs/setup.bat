@echo off
setlocal

REM URL of the zip file
set "ZIPURL=https://github.com/ollama/ollama/releases/download/v0.17.6/ollama-windows-amd64.zip"

REM Name of the downloaded zip
set "ZIPFILE=ollama.zip"

REM Folder to extract to
set "EXTRACTFOLDER=bin"

REM Download the zip file
echo Downloading Ollama zip...
curl -L -o "%ZIPFILE%" "%ZIPURL%"

REM Create extraction folder if it doesn't exist
if not exist "%EXTRACTFOLDER%" mkdir "%EXTRACTFOLDER%"

REM Extract the zip to bin folder
echo Extracting...
powershell -Command "Expand-Archive -Path '%ZIPFILE%' -DestinationPath '%EXTRACTFOLDER%' -Force"

REM Delete the zip file
del "%ZIPFILE%"

echo Done! Ollama extracted to %EXTRACTFOLDER%
pause