#!/bin/bash

echo "=== Concourse Health Check ==="
echo "Check Date: $(date)"
echo ""

echo "1. Docker Container Status:"
docker compose -f ~/concourse-lab/docker-compose.yml ps
echo ""

echo "2. Web UI Connectivity:"
if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/api/v1/info | grep -q "200"; then
    echo "OK: Web UI API reachable at http://localhost:8080"
else
    echo "FAIL: Web UI API not reachable"
fi
echo ""

echo "3. Fly CLI Connectivity:"
if fly -t tutorial teams > /dev/null 2>&1; then
    echo "OK: fly CLI can reach the target"
else
    echo "FAIL: fly CLI cannot reach the target (check 'fly -t tutorial login' status)"
fi
echo ""

echo "4. Pipeline Status:"
fly -t tutorial pipelines
echo ""

echo "5. Webhook Receiver Status:"
if curl -s -o /dev/null -w "%{http_code}" -X POST http://localhost:3000 -d '{}' | grep -q "200"; then
    echo "OK: webhook server responding on port 3000"
else
    echo "FAIL: webhook server not responding"
fi

echo ""
echo "=== Health Check Complete ==="
