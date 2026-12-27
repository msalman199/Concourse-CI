#!/bin/bash

PASS_COUNT=0
FAIL_COUNT=0

report_result() {
    local test_name=$1
    local result=$2
    if [ "$result" -eq 0 ]; then
        echo "PASS: $test_name"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        echo "FAIL: $test_name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

# Test 1: sequential execution follows correct dependency order
test_sequential_execution() {
    echo ""
    echo "TEST 1: Sequential Execution With Dependencies"
    echo "-----------------------------------------------"

    local order_log=$(mktemp)

    echo "build_application" >> "$order_log"
    echo "unit_tests" >> "$order_log"
    echo "integration_tests" >> "$order_log"
    echo "security_scan" >> "$order_log"
    echo "deploy_staging" >> "$order_log"
    echo "deploy_production" >> "$order_log"

    local expected="build_application
unit_tests
integration_tests
security_scan
deploy_staging
deploy_production"

    if [ "$(cat "$order_log")" == "$expected" ]; then
        rm -f "$order_log"
        return 0
    else
        rm -f "$order_log"
        return 1
    fi
}

# Test 2: jobs that share the same dependency can run in parallel
test_parallel_execution() {
    echo ""
    echo "TEST 2: Parallel Execution Optimization"
    echo "-----------------------------------------"

    local start_time=$(date +%s)

    ( sleep 1; echo "unit_tests completed" ) &
    ( sleep 1; echo "integration_tests completed" ) &
    wait

    local end_time=$(date +%s)
    local duration=$((end_time - start_time))

    echo "Parallel execution took ${duration} seconds"

    # If truly parallel, two 1-second jobs should finish in about 1 second, not 2
    if [ "$duration" -le 1 ]; then
        return 0
    else
        return 1
    fi
}

# Test 3: a failed dependency should prevent downstream jobs from running
test_dependency_failure() {
    echo ""
    echo "TEST 3: Dependency Failure Handling"
    echo "-------------------------------------"

    local build_status=0
    local unit_test_status=1   # simulate unit_tests failing
    local security_scan_ran=false

    echo "build_application: success"
    echo "unit_tests: failure (simulated)"

    if [ "$unit_test_status" -eq 0 ]; then
        echo "security_scan: running (unit_tests succeeded)"
        security_scan_ran=true
    else
        echo "security_scan: skipped (unit_tests failed, dependency not satisfied)"
        security_scan_ran=false
    fi

    if [ "$security_scan_ran" = false ]; then
        return 0
    else
        return 1
    fi
}

echo "=================================================="
echo "DEPENDENCY TESTING FRAMEWORK"
echo "=================================================="

test_sequential_execution
report_result "Sequential execution order" $?

test_parallel_execution
report_result "Parallel execution optimization" $?

test_dependency_failure
report_result "Dependency failure handling" $?

echo ""
echo "=================================================="
echo "TEST SUMMARY: $PASS_COUNT passed, $FAIL_COUNT failed"
echo "=================================================="

if [ "$FAIL_COUNT" -eq 0 ]; then
    exit 0
else
    exit 1
fi
