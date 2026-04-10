@echo off
title DEVOPS LAB AUTO SETUP

echo ==============================
echo DEVOPS LAB AUTO SETUP (WINDOWS)
echo ==============================

echo.
echo [0] Checking Docker...

docker version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo Docker is not running!
    echo Please start Docker Desktop first.
    pause
    exit /b
)

echo Docker is running

echo.
echo [1] Creating folders (if not exist)...

IF NOT EXIST data mkdir data
IF NOT EXIST data\postgres mkdir data\postgres
IF NOT EXIST data\sonarqube mkdir data\sonarqube
IF NOT EXIST data\sonarqube\data mkdir data\sonarqube\data
IF NOT EXIST data\sonarqube\logs mkdir data\sonarqube\logs
IF NOT EXIST data\sonarqube\extensions mkdir data\sonarqube\extensions
IF NOT EXIST data\jenkins mkdir data\jenkins

echo Folder ready

echo.
echo [2] Pulling Docker images (first time only)...

docker compose pull

echo.
echo [3] Starting Docker Compose...

docker compose up -d

echo.
echo ==============================
echo LAB IS READY!
echo ==============================

echo.
echo Jenkins  : http://localhost:8080
echo SonarQube: http://localhost:9000

echo.
echo If SonarQube not start:
echo Run this in WSL:
echo wsl
echo sudo sysctl -w vm.max_map_count=262144

echo.
pause