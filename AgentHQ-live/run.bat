@echo off
rem AGENT HQ - start the live bridge and open the dashboard
cd /d "%~dp0"
start "" http://localhost:8787/
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0watcher.ps1"
