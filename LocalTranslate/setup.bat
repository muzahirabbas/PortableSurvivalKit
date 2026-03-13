@echo off
setlocal

REM URLs
set "URL1=https://github.com/niedev/RTranslator/releases/download/2.1.5/RTranslator_2.1.5.apk"
set "URL2=https://github.com/thewh1teagle/lingo/releases/download/v0.0.2/lingo_0.0.2_x64-setup.exe"

REM Download files
echo Downloading RTranslator...
curl -L -O "%URL1%"

echo Downloading Lingo...
curl -L -O "%URL2%"

echo Done! Files downloaded to %cd%
pause