#!/bin/bash

echo "=== Advanced Containerized Pipeline ==="
echo "Starting multi-stage containerized job execution"
echo "Timestamp: $(date)"
echo ""

# Stage 1: Data Preparation
echo "Stage 1: Data Preparation"
docker run --rm \
    -v ~/containerized-jobs/data/input:/input \
    -v ~/containerized-jobs/data/output:/output \
    -v ~/containerized-jobs/data/logs:/logs \
    data-processor:latest

if [ $? -eq 0 ]; then
    echo "✓ Data preparation completed successfully"
else
    echo "✗ Data preparation failed"
    exit 1
fi

# Stage 2: Testing
echo ""
echo "Stage 2: Testing"
docker run --rm test-runner:latest

if [ $? -eq 0 ]; then
    echo "✓ Tests completed successfully"
else
    echo "✗ Tests failed"
    exit 1
fi

# Stage 3: Build
echo ""
echo "Stage 3: Build"
docker run --rm build-runner:latest

if [ $? -eq 0 ]; then
    echo "✓ Build completed successfully"
else
    echo "✗ Build failed"
    exit 1
fi

# Stage 4: Final Verification
echo ""
echo "Stage 4: Final Verification"
docker run --rm basic-job-runner:latest

if [ $? -eq 0 ]; then
    echo "✓ Final verification completed successfully"
else
    echo "✗ Final verification failed"
    exit 1
fi

echo ""
echo "=== Pipeline Summary ==="
echo "All stages completed successfully!"
echo "Processed files: $(ls ~/containerized-jobs/data/output/ | wc -l)"
echo "Log entries: $(wc -l < ~/containerized-jobs/data/logs/processing.log)"
echo "Pipeline completed at: $(date)"
