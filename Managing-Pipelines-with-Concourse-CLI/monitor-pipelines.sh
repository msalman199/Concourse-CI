#!/bin/bash

echo "=== Concourse Pipeline Monitor ==="
echo "Timestamp: $(date)"
echo

echo "=== Pipeline Status ==="
fly -t tutorial pipelines
echo

echo "=== Recent Builds ==="
fly -t tutorial builds --count 10
echo

echo "=== Job Status for hello-world pipeline ==="
fly -t tutorial jobs -p hello-world
echo

echo "=== Job Status for git-example pipeline ==="
fly -t tutorial jobs -p git-example
echo

echo "=== Active Workers ==="
fly -t tutorial workers
echo

echo "Monitor complete at $(date)"
