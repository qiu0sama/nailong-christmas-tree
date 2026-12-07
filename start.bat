@echo off
cd /d "%~dp0"
start "Nailong Christmas Tree Server" /min cmd /c "python -m http.server 8123"
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8123/"
