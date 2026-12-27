@echo off
setlocal EnableExtensions
title Standard Procedures - Install Chinese Patch

rem Default game folder. Edit this line if your game is installed elsewhere.
set "GAME_DIR=D:\SteamLibrary\steamapps\common\Standard Procedures"

rem If this bat sits inside the game folder, use that folder instead.
if not exist "%~dp0Standard_Procedures.exe" goto :game_dir_ready
set "GAME_DIR=%~dp0"
if "%GAME_DIR:~-1%"=="\" set "GAME_DIR=%GAME_DIR:~0,-1%"
:game_dir_ready

set "PKG=%~dp0Standard_Procedures.cn.pck"
if not exist "%PKG%" set "PKG=%~dp0..\tools\out\Standard_Procedures.pck"

if not exist "%PKG%" (
  echo [ERROR] Chinese patch package not found.
  echo Looked for "%~dp0Standard_Procedures.cn.pck"
  echo        or "%~dp0..\tools\out\Standard_Procedures.pck"
  echo.
  pause
  exit /b 1
)

if not exist "%GAME_DIR%\Standard_Procedures.exe" (
  echo [ERROR] Game folder not found: "%GAME_DIR%"
  echo Edit this bat and change GAME_DIR to your game folder.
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

if not exist "%GAME_DIR%\Standard_Procedures.pck.orig" (
  echo Backing up original Standard_Procedures.pck ...
  copy /Y "%GAME_DIR%\Standard_Procedures.pck" "%GAME_DIR%\Standard_Procedures.pck.orig" >nul
  if errorlevel 1 (
    echo [ERROR] Backup failed. Nothing was changed.
    echo.
    pause
    exit /b 1
  )
)

echo Installing Chinese patch ...
copy /Y "%PKG%" "%GAME_DIR%\Standard_Procedures.pck" >nul
if errorlevel 1 (
  echo [ERROR] Install failed.
  echo.
  pause
  exit /b 1
)

echo.
echo [OK] Chinese patch installed.
echo Launch the game from Steam to play.
echo.
pause
exit /b 0
