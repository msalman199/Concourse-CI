#!/bin/bash
set -e

echo "=== Pipeline Performance Analysis ==="
echo ""

echo "Job durations as defined in the pipeline (approximate, from sleep values):"
echo "  initialize-pipeline:   3s"
echo "  build-application:     13s (5s + 8s)"
echo "  build-documentation:   11s (6s + 5s)"
echo "  unit-tests:            10s"
echo "  integration-tests:     12s"
echo "  security-scan:         15s"
echo "  prepare-deployment:    4s"
echo ""

seq_total=$((3 + 13 + 11 + 10 + 12 + 15 + 4))
build_parallel_max=13   # max(build-application, build-documentation)
test_parallel_max=15    # max(unit-tests, integration-tests, security-scan)
parallel_total=$((3 + build_parallel_max + test_parallel_max + 4))

echo "If every job ran one after another (sequential): ${seq_total}s total"
echo "With the parallel pipeline as designed (critical path): ${parallel_total}s total"
echo ""

saved=$((seq_total - parallel_total))
echo "Time saved by running jobs in parallel: ${saved}s"
echo ""
echo "Key point: total pipeline time is bounded by the LONGEST job in each"
echo "parallel group (the critical path), not the sum of all jobs in that group."
