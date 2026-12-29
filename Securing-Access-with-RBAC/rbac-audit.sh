#!/bin/bash

echo "=== RBAC Audit Report ==="
echo "Generated on: $(date)"
echo

# List all teams
echo "Current Teams:"
fly -t main teams

echo
echo "Team Details:"

# Get team information
for team in main development-team viewer-team production-team; do
    echo "--- Team: $team ---"
    fly -t main get-team -n $team 2>/dev/null || echo "Team $team not found"
    echo
done

# List all pipelines
echo "All Pipelines:"
fly -t main pipelines

echo
echo "=== Audit Complete ==="
