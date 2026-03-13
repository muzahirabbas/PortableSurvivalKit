@echo off
setlocal

REM URL of the zip file
set "ZIPURL=https://download.kiwix.org/release/kiwix-desktop/kiwix-desktop_windows_x64.zip"

REM Name of the downloaded zip
set "ZIPFILE=kiwix.zip"

REM Folder to extract to
set "EXTRACTFOLDER=files"

REM Download the zip file
echo Downloading Kiwix zip...
curl -L -o "%ZIPFILE%" "%ZIPURL%"

REM Create extraction folder if it doesn't exist
if not exist "%EXTRACTFOLDER%" mkdir "%EXTRACTFOLDER%"

REM Extract the zip to files folder
echo Extracting...
powershell -Command "Expand-Archive -Path '%ZIPFILE%' -DestinationPath '%EXTRACTFOLDER%' -Force"

REM Delete the zip file
del "%ZIPFILE%"

echo Done! Kiwix extracted to %EXTRACTFOLDER%
pause