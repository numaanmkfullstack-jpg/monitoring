#!/bin/bash
# Run on DevOps VM inside monitoring/devops-vm/
set -e

if [ -z "$1" ]; then
  echo "Usage: bash setup-devops-vm.sh <APP_VM_IP>"
  echo "Example: bash setup-devops-vm.sh 192.168.56.10"
  exit 1
fi

APP_VM_IP="$1"

sed "s/APP_VM_IP/${APP_VM_IP}/g" prometheus/prometheus.yml > prometheus/prometheus.generated.yml
mv prometheus/prometheus.generated.yml prometheus/prometheus.yml

echo "Starting Prometheus, Loki, Grafana, node-exporter, cAdvisor..."
docker compose up -d

echo ""
echo "DevOps VM monitoring stack is up."
echo "  Prometheus: http://$(hostname -I | awk '{print $1}'):9090"
echo "  Grafana:    http://$(hostname -I | awk '{print $1}'):3000  (admin / admin)"
echo "  Loki:       http://$(hostname -I | awk '{print $1}'):3100"
echo ""
echo "Next: open Prometheus → Status → Targets and confirm app-vm-node + app-vm-cadvisor are UP."
