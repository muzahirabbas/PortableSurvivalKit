@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0bin"

:: Environment Setup (Preserved from original)
set USERPROFILE=%cd%\data\user
set LOCALAPPDATA=%cd%\data\AppData\Loca
set OLLAMA_MODELS=%cd%\data
set OLLAMA_HOST=http://localhost:11434

:: Start Ollama in the background
echo Starting Ollama server...
start "" ollama.exe serve

:: Wait for server to initialize
timeout /t 5 /nobreak >nul

:menu
cls
echo ==============================================================================
echo                      OLLAMA MODEL DOWNLOADER - SELECTION MENU
echo ==============================================================================
echo #  MODEL NAME                ^| RAM REQ. ^| PRIMARY USE / PURPOSE
echo ------------------------------------------------------------------------------
echo [1] dolphin3-8b (Abl)        ^| 8GB+     ^| General Purpose (Coding, Math, Agents)
echo [2] qwen3-8b (Abl)           ^| 8GB+     ^| High-perf General Chat ^& Reasoning
echo [3] deepseek-r1-8b (Abl)     ^| 8GB+     ^| Complex Reasoning (Scientific/Math)
echo [4] gemma3-1b (Abl)          ^| 2GB+     ^| Vision ^& Text for Edge/Mobile
echo [5] llama3.2-3b (Abl)        ^| 4GB+     ^| Fast General Purpose Assistant
echo [6] qwen2.5-1m-7b (Abl)      ^| 8GB+     ^| Extreme Long-Context (1M tokens)
echo [7] gpt-oss-20b (Abl)        ^| 24GB+    ^| Advanced Logic ^& Large Scale Tasks
echo [8] huihui-moe-5b (Abl)      ^| 6GB+     ^| Efficient Mixture-of-Experts Chat
echo [9] tinydolphin-1.1b         ^| 2GB+     ^| Creative Writing ^& Fast Chat
echo [10] mistral-7b              ^| 8GB+     ^| Versatile, Multi-purpose Leader
echo [11] translategemma3-12b     ^| 12GB+    ^| High-Fidelity Translation (rinex20)
echo [12] dolphin-mistral-7b      ^| 8GB+     ^| Uncensored Conversationalist
echo [13] translategemma-4b       ^| 4GB+     ^| Efficient Multilingual Translation
echo [14] translategemma-12b      ^| 12GB+    ^| High-Quality Global Translation
echo [15] hy-mt1.5-7b (Abl)       ^| 8GB+     ^| Specialized Machine Translation
echo [16] hy-mt1.5-1.8b (Abl)     ^| 2GB+     ^| Lightweight Machine Translation
echo [Q] Quit
echo ==============================================================================
set /p choice="Select a model number to download or Q to quit: "

if /i "%choice%"=="1"  set MODEL=huihui_ai/dolphin3-abliterated:8b
if /i "%choice%"=="2"  set MODEL=huihui_ai/qwen3-abliterated:8b
if /i "%choice%"=="3"  set MODEL=huihui_ai/deepseek-r1-abliterated:8b
if /i "%choice%"=="4"  set MODEL=huihui_ai/gemma3-abliterated:1b
if /i "%choice%"=="5"  set MODEL=huihui_ai/llama3.2-abliterate:3b
if /i "%choice%"=="6"  set MODEL=huihui_ai/qwen2.5-1m-abliterated:7b
if /i "%choice%"=="7"  set MODEL=huihui_ai/gpt-oss-abliterated:20b
if /i "%choice%"=="8"  set MODEL=huihui_ai/huihui-moe-abliterated:5b
if /i "%choice%"=="9"  set MODEL=tinydolphin:1.1b
if /i "%choice%"=="10" set MODEL=mistral:7b
if /i "%choice%"=="11" set MODEL=rinex20/translategemma3:12b
if /i "%choice%"=="12" set MODEL=dolphin-mistral:7b
if /i "%choice%"=="13" set MODEL=translategemma:4b
if /i "%choice%"=="14" set MODEL=translategemma:12b
if /i "%choice%"=="15" set MODEL=huihui_ai/hy-mt1.5-abliterated:7b
if /i "%choice%"=="16" set MODEL=huihui_ai/hy-mt1.5-abliterated:1.8b
if /i "%choice%"=="Q"  exit

if defined MODEL (
    echo.
    echo ---------------------------------------------------------
    echo Preparing to pull: %MODEL%
    echo Please ensure you have sufficient disk space.
    echo ---------------------------------------------------------
    ollama.exe pull %MODEL%
    echo.
    echo Download completed. Press any key to return to menu...
    pause >nul
    set MODEL=
    goto menu
) else (
    echo [ERROR] Invalid selection. Please choose a number from the list.
    timeout /t 2 >nul
    goto menu
)