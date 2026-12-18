@echo off
setlocal
set "VODKA_DIR=%~dp0"
if "%VODKA_DIR:~-1%"=="\" set "VODKA_DIR=%VODKA_DIR:~0,-1%"

if not exist "%VODKA_DIR%\vodka-launcher.exe" (
    echo [ERROR] Please place Launch-Vodka.bat inside your official VODKA folder next to vodka-launcher.exe!
    pause
    exit /b 1
)
if not exist "%VODKA_DIR%\vodka.exe" (
    echo [ERROR] Missing vodka.exe in "%VODKA_DIR%"!
    pause
    exit /b 1
)

rem Enforce Windows High Performance power plan (silently skipped if blocked by OS policy)
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1

set "MIMALLOC_PURGE_DELAY=10"
set "LARP_CACHE_DIR=%VODKA_DIR%\cache"
set "LARP_DATA_DIR=%VODKA_DIR%\data"
set "LARP_BG_ECORES=1"
set "LARP_INFLATE_CACHE_MB=512"
set "LARP_DEFER_LISTS=1"
set "LARP_THIN_THREADS=6"
set "LARP_ADAPTIVE_MIP_LIMITS=1"
set "LARP_CARD_HEAP_MB=32"
set "LARP_TIER_A_TUNE=1"

if not exist "%LARP_CACHE_DIR%" mkdir "%LARP_CACHE_DIR%"
if not exist "%LARP_DATA_DIR%" mkdir "%LARP_DATA_DIR%"

cd /d "%VODKA_DIR%"
start "" "%VODKA_DIR%\vodka-launcher.exe"
