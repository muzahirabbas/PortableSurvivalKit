@echo off
echo Starting Ollama server...

cd /d "%~dp0bin"

set CUDA_VISIBLE_DEVICES=-1
set OLLAMA_FLASH_ATTENTION=false
set OLLAMA_LLM_LIBRARY=cpu
set USERPROFILE=%cd%\data\user
set LOCALAPPDATA=%cd%\data\AppData\Loca
set OLLAMA_MODELS=%cd%\data
set OLLAMA_HOST=http://localhost:11434

cd /d ".."

start "" bin\Ollama.exe serve

timeout /t 3

start "" bin\tiny-ollama-chat.exe

pause