#!/bin/bash
# ============================================================
# Section 1: Configuring Access — IAM Deny Policy Example
# ============================================================
# IAM Deny Policies explicitly deny access regardless of allow policies.
# Deny rules are evaluated AFTER allow rules, so DENY always wins.
# Up to 500 deny rules per policy.
# Requires: roles/iam.denyAdmin to create/update
# ============================================================

set -euo pipefail

ORG_ID="${1:?Usage: $0 <ORG_ID>}"
POLICY_FILE="${2:-deny-policy.json}"

echo "=== Creating IAM Deny Policy ==="
echo "Organization: ${ORG_ID}"
echo "Policy file:  ${POLICY_FILE}"

# Create the deny policy at organization level
gcloud iam policies create deny-sensitive-permissions \
    --attachment-point="organizations/${ORG_ID}" \
    --kind=denypolicies \
    --policy-file="${POLICY_FILE}" \
    --display-name="Block sensitive permissions"

echo ""
echo "=== Verify Deny Policy ==="
gcloud iam policies describe deny-sensitive-permissions \
    --attachment-point="organizations/${ORG_ID}" \
    --kind=denypolicies \
    --format="yaml(displayName,rules)"

echo ""
echo "=== Testing: Attempting to list deny policies ==="
gcloud iam policies list \
    --attachment-point="organizations/${ORG_ID}" \
    --kind=denypolicies \
    --format="table(name,displayName,etag)"

echo ""
echo "=== Updating a deny rule (e.g., add a contractor restriction) ==="
cat > updated-deny-policy.json <<'EOF'
{
  "displayName": "Block-Sensitive-Permissions",
  "rules": [
    {
      "denyRule": {
        "deniedPrincipals": ["user:contractor-*@company.com"],
        "deniedPermissions": [
          "storage.objects.delete",
          "bigquery.tables.delete"
        ],
        "condition": {
          "title": "contractor-no-delete",
          "description": "Contractors cannot delete storage or BigQuery resources",
          "expression": "request.time < timestamp('2025-12-31T00:00:00Z')"
        },
        "effect": "DENY"
      }
    }
  ]
}
EOF

gcloud iam policies update deny-sensitive-permissions \
    --attachment-point="organizations/${ORG_ID}" \
    --kind=denypolicies \
    --policy-file="updated-deny-policy.json"

echo ""
echo "=== Done ==="
