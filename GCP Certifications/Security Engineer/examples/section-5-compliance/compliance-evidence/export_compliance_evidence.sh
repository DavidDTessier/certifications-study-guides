#!/bin/bash
# ============================================================
# Section 5: Compliance — Evidence Collection for Audits
# ============================================================
# This script exports compliance evidence for regulatory audits:
#   - SCC findings (security issues)
#   - IAM policies (access review)
#   - Organization policies (guardrails)
#   - Audit logs (activity trail)
#   - Binary Authorization attestations (supply chain)
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
PROJECT_ID="${2:-security-engineer-demo}"
OUTPUT_DIR="${3:-./compliance-evidence}"

echo "=== Compliance Evidence Collection ==="
echo "Organization: ${ORG_ID}"
echo "Project:      ${PROJECT_ID}"
echo "Output dir:   ${OUTPUT_DIR}"
echo ""

# Create output directory
mkdir -p "${OUTPUT_DIR}"

# -----------------------------------------------------------
# 1. Export SCC findings (security issues)
# -----------------------------------------------------------
echo "=== Exporting SCC findings ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter='category in ("PUBLIC_BUCKET_ACL", "OPEN_FIREWALL", "PUBLIC_SQL_INSTANCE", "MFA_NOT_ENFORCED", "NON_ORG_IAM_MEMBER", "SSL_NOT_ENFORCED")' \
    --format=csv > "${OUTPUT_DIR}/scc-findings.csv"

echo "SCC findings exported to: ${OUTPUT_DIR}/scc-findings.csv"

# -----------------------------------------------------------
# 2. Export IAM policies for access review
# -----------------------------------------------------------
echo ""
echo "=== Exporting IAM policies ==="
gcloud projects get-iam-policy "${PROJECT_ID}" \
    --format=json > "${OUTPUT_DIR}/iam-policy.json"

echo "IAM policies exported to: ${OUTPUT_DIR}/iam-policy.json"

# -----------------------------------------------------------
# 3. Export organization policies
# -----------------------------------------------------------
echo ""
echo "=== Exporting organization policies ==="
gcloud resource-manager org-policies list \
    --organization="${ORG_ID}" \
    --format=json > "${OUTPUT_DIR}/org-policies.json"

echo "Organization policies exported to: ${OUTPUT_DIR}/org-policies.json"

# -----------------------------------------------------------
# 4. Export audit logs for specific time period
# -----------------------------------------------------------
echo ""
echo "=== Exporting audit logs (January 2024) ==="
gcloud logging read \
    'timestamp>="2024-01-01T00:00:00Z" AND timestamp<="2024-01-31T23:59:59Z"' \
    --project="${PROJECT_ID}" \
    --format=json > "${OUTPUT_DIR}/audit-logs-jan2024.json"

echo "Audit logs exported to: ${OUTPUT_DIR}/audit-logs-jan2024.json"

# -----------------------------------------------------------
# 5. Export service account list
# -----------------------------------------------------------
echo ""
echo "=== Exporting service accounts ==="
gcloud iam service-accounts list \
    --project="${PROJECT_ID}" \
    --format=json > "${OUTPUT_DIR}/service-accounts.json"

echo "Service accounts exported to: ${OUTPUT_DIR}/service-accounts.json"

# -----------------------------------------------------------
# 6. Export Binary Authorization attestations
# -----------------------------------------------------------
echo ""
echo "=== Exporting Binary Authorization attestations ==="
gcloud binauthz attestations list \
    --project="${PROJECT_ID}" \
    --format=json > "${OUTPUT_DIR}/binauthz-attestations.json"

echo "Binary Authorization attestations exported to: ${OUTPUT_DIR}/binauthz-attestations.json"

# -----------------------------------------------------------
# 7. Export Access Approval logs
# -----------------------------------------------------------
echo ""
echo "=== Exporting Access Approval logs ==="
gcloud logging read \
    'protoPayload.serviceName="accessapproval.googleapis.com"' \
    --project="${PROJECT_ID}" \
    --format=json > "${OUTPUT_DIR}/access-approval-logs.json"

echo "Access Approval logs exported to: ${OUTPUT_DIR}/access-approval-logs.json"

# -----------------------------------------------------------
# 8. Export Assured Workloads configuration
# -----------------------------------------------------------
echo ""
echo "=== Exporting Assured Workloads configuration ==="
gcloud assured-workloads workloads list \
    --organization="${ORG_ID}" \
    --location="us-east1" \
    --format=json > "${OUTPUT_DIR}/assured-workloads.json"

echo "Assured Workloads configuration exported to: ${OUTPUT_DIR}/assured-workloads.json"

# -----------------------------------------------------------
# 9. Generate compliance summary report
# -----------------------------------------------------------
echo ""
echo "=== Generating compliance summary report ==="
cat > "${OUTPUT_DIR}/compliance-summary.md" <<EOF
# Compliance Evidence Summary

## Organization
- Organization ID: ${ORG_ID}
- Project ID: ${PROJECT_ID}
- Report Date: $(date -u +%Y-%m-%dT%H:%M:%SZ)

## Evidence Collected
- SCC Findings: scc-findings.csv
- IAM Policies: iam-policy.json
- Organization Policies: org-policies.json
- Audit Logs (Jan 2024): audit-logs-jan2024.json
- Service Accounts: service-accounts.json
- Binary Authorization Attestations: binauthz-attestations.json
- Access Approval Logs: access-approval-logs.json
- Assured Workloads: assured-workloads.json

## Compliance Frameworks
- FedRAMP Moderate/High
- HIPAA
- PCI-DSS
- GDPR
- SOX
- ISO 27001
- NIST 800-53
- CIS Benchmarks
EOF

echo "Compliance summary report generated: ${OUTPUT_DIR}/compliance-summary.md"

# -----------------------------------------------------------
# 10. List all exported files
# -----------------------------------------------------------
echo ""
echo "=== All exported files ==="
ls -la "${OUTPUT_DIR}/"

echo ""
echo "=== Done ==="
echo "Compliance evidence collected in: ${OUTPUT_DIR}/"