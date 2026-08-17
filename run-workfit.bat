@echo off
title WorkFit - Backend + Frontend
color 0A

echo.
echo  ╔══════════════════════════════════════════════╗
echo  ║        WorkFit Development Launcher          ║
echo  ║     Backend (.NET) + Frontend (Angular)      ║
echo  ╚══════════════════════════════════════════════╝
echo.

:: ──────────────────────────────────────────────
:: Configuration
:: ──────────────────────────────────────────────
set BACKEND_DIR=D:\Data\w\WorkFitBackend
set FRONTEND_DIR=D:\Data\w\WorkFitFrontend
set BACKEND_PROJECT=%BACKEND_DIR%\src\WorkFit.Host\WorkFit.Host.csproj

:: ──────────────────────────────────────────────
:: Start Backend
:: ──────────────────────────────────────────────
echo [1/2] Starting Backend (dotnet run) ...
echo       URL: http://localhost:5247
echo       Swagger: http://localhost:5247/swagger
echo.

start "WorkFit Backend" cmd /k "cd /d %BACKEND_DIR% && dotnet run --project src\WorkFit.Host\WorkFit.Host.csproj --launch-profile http"

:: Wait a few seconds for backend to start
echo       Waiting 5 seconds for backend to initialize...
timeout /t 5 /nobreak >nul

:: ──────────────────────────────────────────────
:: Start Frontend
:: ──────────────────────────────────────────────
echo [2/2] Starting Frontend (ng serve) ...
echo       URL: http://localhost:4200
echo.

start "WorkFit Frontend" cmd /k "cd /d %FRONTEND_DIR% && npx ng serve --open"

:: ──────────────────────────────────────────────
:: Done
:: ──────────────────────────────────────────────
echo.
echo  ┌──────────────────────────────────────────────┐
echo  │  Both servers are starting in new windows!    │
echo  │                                               │
echo  │  Backend:   http://localhost:5247              │
echo  │  Swagger:   http://localhost:5247/swagger      │
echo  │  Frontend:  http://localhost:4200              │
echo  │                                               │
echo  │  Close the terminal windows to stop them.     │
echo  └──────────────────────────────────────────────┘
echo.
pause
