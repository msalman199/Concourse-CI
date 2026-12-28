#!/bin/bash

echo "=== RBAC Validation Script ==="
echo

# Test 1: Admin Access
echo "Test 1: Validating Admin Access"
fly -t admin-validation login -c http://localhost:8080 -u admin -p admin -n main
admin_pipelines=$(fly -t admin-validation pipelines | wc -l)
echo "Admin can see $admin_pipelines pipelines"

# Test 2: Developer Access
echo "Test 2: Validating Developer Access"
fly -t dev-validation login -c http://localhost:8080 -u developer -p devpass -n development-team
dev_pipelines=$(fly -t dev-validation pipelines | wc -l)
echo "Developer can see $dev_pipelines pipelines"

# Test 3: Viewer Access
echo "Test 3: Validating Viewer Access"
fly -t viewer-validation login -c http://localhost:8080 -u viewer -p viewpass -n viewer-team
viewer_pipelines=$(fly -t viewer-validation pipelines | wc -l)
echo "Viewer can see $viewer_pipelines pipelines"

# Test 4: Permission Validation
echo "Test 4: Testing Permission Restrictions"
echo "Attempting unauthorized access..."

# Developer trying to access main team (should fail)
if fly -t dev-validation login -c http://localhost:8080 -u developer -p devpass -n main 2>/dev/null; then
    echo "ERROR: Developer should not access main team"
else
    echo "SUCCESS: Developer correctly denied access to main team"
fi

echo
echo "=== RBAC Validation Complete ==="
