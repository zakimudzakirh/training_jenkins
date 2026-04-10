#!/bin/bash

echo "=============================="
echo "DEVOPS LAB AUTO SETUP (LINUX)"
echo "=============================="

echo ""
echo "[0] Checking Docker..."

if ! docker info > /dev/null 2>&1; then
  echo "Docker is not running!"
  echo "Please start Docker first."
  exit 1
fi

echo "Docker is running"

echo ""
echo "[1] Setting vm.max_map_count (required for SonarQube)..."

CURRENT=$(sysctl -n vm.max_map_count)

if [ "$CURRENT" -lt "262144" ]; then
  echo "vm.max_map_count is too low ($CURRENT)"
  echo "Updating..."

  sudo sysctl -w vm.max_map_count=262144

  if [ $? -ne 0 ]; then
    echo "Failed to set vm.max_map_count"
    echo "Run manually: sudo sysctl -w vm.max_map_count=262144"
    exit 1
  fi
else
  echo "vm.max_map_count already OK ($CURRENT)"
fi

echo ""
echo "[2] Creating folders (if not exist)..."

mkdir -p data/postgres
mkdir -p data/sonarqube/data
mkdir -p data/sonarqube/logs
mkdir -p data/sonarqube/extensions
mkdir -p data/jenkins

echo "Folder ready"

echo ""
echo "[3] Pulling Docker images (first time only)..."

docker compose pull

echo ""
echo "[4] Starting Docker Compose..."

docker compose up -d

echo ""
echo "[5] Checking running containers..."

docker ps

echo ""
echo "=============================="
echo "LAB IS READY!"
echo "=============================="

echo ""
echo "Jenkins   : http://localhost:8080"
echo "SonarQube : http://localhost:9000"

echo ""
echo "If SonarQube not accessible:"
echo "Check logs:"
echo "docker logs sonarqube"
echo ""