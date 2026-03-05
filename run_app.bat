@echo off
TITLE B.L.A.S.T. Server
echo Starting B.L.A.S.T. Application on Localhost...
powershell -ExecutionPolicy Bypass -File "%~dp0start_server.ps1"
pause
