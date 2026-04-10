#!/bin/bash

echo "=============================="
echo "DEVOPS LAB AUTO SETUP (MAC)"
echo "=============================="

echo ""
echo "[0] Checking Docker..."

if ! docker info > /dev/null 2>&1; then
  echo "Docker is not running!"
  echo "Please start Docker Desktop first."
  exit 1
fi

echo "Docker is running"

echo ""
echo "[1] Creating folders (if not exist)..."

mkdir -p data/postgres
mkdir -p data/sonarqube/data
mkdir -p data/sonarqube/logs
mkdir -p data/sonarqube/extensions
mkdir -p data/jenkins

echo "Folder ready"

echo ""
echo "[2] Pulling Docker images (first time only)..."

docker compose pull

echo ""
echo "[3] Starting Docker Compose..."

docker compose up -d

echo ""
echo "[4] Checking running containers..."

docker ps

echo ""
echo "=============================="
echo "LAB IS READY!"
echo "=============================="

echo ""
echo "Jenkins   : http://localhost:8080"
echo "SonarQube : http://localhost:9000"

echo ""
echo "If SonarQube not starting:"
echo "Run this:"
echo "wsl (for Windows) OR increase vm.max_map_count on Linux"

echo ""