@echo off
setlocal enabledelayedexpansion
title Kiwix Library Downloader

:: Create the destination folder
if not exist "zlms" mkdir "zlms"

:menu
cls
echo ======================================================
echo           KIWIX WIKIPEDIA DOWNLOADER
echo ======================================================
echo 1. Wikipedia (Text Only) - 11.5 GiB
echo    [en_all_mini_2025-12]
echo.
echo 2. Wikipedia (With Images) - 47.7 GiB
echo    [en_all_nopic_2025-12]
echo.
echo 3. Wikipedia 100 (Top 100 Articles) - 319 MiB
echo    [en_100_2026-01]
echo.
echo 4. Wikipedia 0.8 (45k Best, Maxi) - 7.45 GiB
echo    [en_wp1-0.8_maxi_2026-01]
echo.
echo 5. Wikipedia 0.8 (45k Best, No Pic) - 1.84 GiB
echo    [en_wp1-0.8_nopic_2026-01]
echo.
echo 6. Exit
echo ======================================================
set /p choice="Select an option (1-6): "

if "%choice%"=="1" set "url=https://download.kiwix.org/zim/wikipedia/wikipedia_en_all_mini_2025-12.zim" & set "file=wikipedia_en_all_mini_2025-12.zim"
if "%choice%"=="2" set "url=https://download.kiwix.org/zim/wikipedia/wikipedia_en_all_nopic_2025-12.zim" & set "file=wikipedia_en_all_nopic_2025-12.zim"
if "%choice%"=="3" set "url=https://download.kiwix.org/zim/wikipedia/wikipedia_en_100_2026-01.zim" & set "file=wikipedia_en_100_2026-01.zim"
if "%choice%"=="4" set "url=https://download.kiwix.org/zim/wikipedia/wikipedia_en_wp1-0.8_maxi_2026-01.zim" & set "file=wikipedia_en_wp1-0.8_maxi_2026-01.zim"
if "%choice%"=="5" set "url=https://download.kiwix.org/zim/wikipedia/wikipedia_en_wp1-0.8_nopic_2026-01.zim" & set "file=wikipedia_en_wp1-0.8_nopic_2026-01.zim"
if "%choice%"=="6" exit

if defined url (
    echo.
    echo Downloading !file! to folder "zlms"...
    echo Please wait, this may take a long time depending on your connection.
    curl -L --output "zlms\!file!" "!url!"
    echo.
    echo Download Complete!
    pause
    goto menu
) else (
    echo Invalid selection, please try again.
    timeout /t 2 >nul
    goto menu
)