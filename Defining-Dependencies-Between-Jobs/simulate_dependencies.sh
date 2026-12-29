#!/bin/bash
export PROJECT_NAME="dependency-demo"
export BUILD_VERSION="1.0.0"

run_job() {
    local job_name=$1
    local dependencies=$2

    echo ""
    echo "----------------------------------------"
    echo "EXECUTING JOB: $job_name"
    echo "DEPENDENCIES: $dependencies"
    echo "----------------------------------------"

    case $job_name in
        "build_application")
            ./scripts/build.sh
            date > build/build_timestamp.txt
            ;;
        "unit_tests")
            cat build/build_timestamp.txt
            python3 tests/test_app.py
            ;;
        "integration_tests")
            cat build/build_timestamp.txt
            python3 build/app.py
            ;;
        "security_scan")
            ./scripts/security_scan.sh
            echo "Security scan completed at $(date)" > reports/security_report.txt
            ;;
        "deploy_staging")
            cat reports/security_report.txt
            ./scripts/deploy.sh
            ;;
        "deploy_production")
            ./scripts/deploy.sh
            ;;
    esac

    echo "Job $job_name completed successfully!"
}

echo "================================================="
echo "SIMULATING PIPELINE WITH DEPENDENCY MANAGEMENT"
echo "================================================="

run_job "build_application" "none"

echo ""
echo "Running unit_tests and integration_tests in parallel (both need only build_application)..."
( run_job "unit_tests" "build_application" ) &
( run_job "integration_tests" "build_application" ) &
wait

run_job "security_scan" "unit_tests, integration_tests"
run_job "deploy_staging" "security_scan"
run_job "deploy_production" "deploy_staging"

echo ""
echo "================================================="
echo "PIPELINE EXECUTION COMPLETED SUCCESSFULLY!"
echo "================================================="
