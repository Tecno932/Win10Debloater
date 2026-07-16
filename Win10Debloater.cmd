@echo off
title Win10 Debloater

:: Comprobar permisos de administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ============================================
    echo Se requieren permisos de administrador.
    echo.
    echo Solicitando elevacion...
    echo ============================================
    echo.

    powershell -Command "Start-Process '%~f0' -Verb RunAs"

    exit
)

powershell -ExecutionPolicy Bypass -NoProfile -File "%~dp0Win10Debloater.ps1"

exit