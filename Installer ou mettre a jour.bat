@echo off
chcp 65001 >nul
echo Installation / mise a jour des applis d'atelier...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer.ps1"
echo.
pause
