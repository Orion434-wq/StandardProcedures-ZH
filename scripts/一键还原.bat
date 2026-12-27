@echo off
setlocal EnableExtensions
title Standard Procedures - Restore Original Package

rem Default game folder. Edit this line if your game is installed elsewhere.
set "GAME_DIR=D:\SteamLibrary\steamapps\common\Standard Procedures"

rem If this bat sits inside the game folder, use that folder instead.
if not exist "%~dp0Standard_Procedures.exe" goto :game_dir_ready
set "GAME_DIR=%~dp0"
if "%GAME_DIR:~-1%"=="\" set "GAME_DIR=%GAME_DIR:~0,-1%"
:game_dir_ready

if not exist "%GAME_DIR%\Standard_Procedures.pck.orig" (
  echo [ERROR] Backup not found: "%GAME_DIR%\Standard_Procedures.pck.orig"
  echo Nothing to restore.
  echo.
  pause
  exit /b 1
)

rem A crashed/closed game can leave a 0-thread zombie entry in tasklist, so check real running processes.
powershell -NoProfile -Command "if (Get-Process -Name 'Standard_Procedures' -ErrorAction SilentlyContinue | Where-Object { $_.Threads.Count -gt 0 }) { exit 1 } else { exit 0 }" >nul 2>nul
if errorlevel 1 (
  echo [ERROR] The game is running. Close it first and try again.
  echo.
  pause
  exit /b 1
)

echo Restoring original package ...
copy /Y "%GAME_DIR%\Standard_Procedures.pck.orig" "%GAME_DIR%\Standard_Procedures.pck" >nul
if errorlevel 1 (
  echo [ERROR] Restore failed.
  echo.
  pause
  exit /b 1
)

echo.
echo [OK] Original package restored.
echo.
pause
exit /b 0
