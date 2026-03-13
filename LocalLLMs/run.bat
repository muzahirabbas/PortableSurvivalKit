@echo off
echo Starting Ollama server...

cd /d "%~dp0bin"

set USERPROFILE=%cd%\data\user
set LOCALAPPDATA=%cd%\data\AppData\Loca
set OLLAMA_MODELS=%cd%\data
set OLLAMA_HOST=http://localhost:11434

cd /d ".."

start "" bin\Ollama.exe serve

timeout /t 3

start "" bin\tiny-ollama-chat.exe

pause