#!/bin/bash
# Run on APP VM inside monitoring/app-vm/
set -e

if [ -z "$1" ]; then
  echo "Usage: bash setup-app-vm.sh <DEVOPS_VM_IP>"
  echo "Example: bash setup-app-vm.sh 192.168.56.11"
  exit 1
fi

DEVOPS_VM_IP="$1"

sed "s/DEVOPS_VM_IP/${DEVOPS_VM_IP}/g" promtail/promtail.yaml > promtail/promtail.generated.yaml
mv promtail/promtail.generated.yaml promtail/promtail.yaml

echo "Starting node-exporter, cAdvisor, Promtail..."
docker compose up -d

echo ""
echo "APP VM agents are up."
echo "  node-exporter: port 9100"
echo "  cAdvisor:      port 8081"
echo "  Promtail:      shipping logs to http://${DEVOPS_VM_IP}:3100"
echo ""
echo "Quick checks:"
echo "  curl -s http://localhost:9100/metrics | head"
echo "  curl -s http://localhost:8081/metrics | head"
