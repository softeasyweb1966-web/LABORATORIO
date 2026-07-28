@echo off
title Laboratorio Clinico - Sistema de Gestion
color 1F
cls

echo.
echo  ============================================
echo   LABORATORIO CLINICO - Sistema de Gestion
echo  ============================================
echo.
echo  Iniciando servidor...
echo  URL: http://127.0.0.1:5000
echo.
echo  Abriendo navegador...
echo  (Presione Ctrl+C para detener el servidor)
echo  ============================================
echo.

cd /d "%~dp0"

REM Abrir el navegador despues de 3 segundos
start /min cmd /c "timeout /t 3 /nobreak >nul && start http://127.0.0.1:5000"

REM Iniciar el servidor
LabClinico.exe

echo.
echo  Servidor detenido.
pause
