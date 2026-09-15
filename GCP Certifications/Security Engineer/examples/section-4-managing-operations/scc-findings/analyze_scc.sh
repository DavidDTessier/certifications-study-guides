#!/bin/bash
# ============================================================
# Section 4: Managing Operations — Security Command Center
# ============================================================
# SCC provides security findings, threat detection, and compliance
# reporting. This script demonstrates querying and managing findings.
#
# SCC Tiers:
#   - Standard (free): Security Health Analytics, Web Security Scanner
#   - Premium ($$$): + Event Threat Detection, Container Threat Detection,
#     VM Threat Detection, Policy Intelligence, Compliance dashboards
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
PROJECT_ID="${2:-security-engineer-demo}"
REGION="${3:-us-central1}"

echo "=== Security Command Center (SCC) Analysis ==="
echo "Organization: ${ORG_ID}"
echo "Project:      ${PROJECT_ID}"
echo ""

# -----------------------------------------------------------
# 1. Enable SCC API
# -----------------------------------------------------------
echo "=== Enabling Security Command Center API ==="
gcloud services enable securitycommandcenter.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. List findings (default: last 7 days)
# -----------------------------------------------------------
echo ""
echo "=== Listing recent findings ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="category in ('PUBLIC_BUCKET_ACL', 'OPEN_FIREWALL', 'MFA_NOT_ENFORCED')" \
    --format="table(name,category,severity,resource_name)" \
    --limit=20

# -----------------------------------------------------------
# 3. Mute individual findings
# -----------------------------------------------------------
echo ""
echo "=== Muting individual findings ==="
# Get a finding ID to mute
FINDING_ID=$(gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="category=PUBLIC_BUCKET_ACL" \
    --format="value(name)" \
    --limit=1)

if [ -n "${FINDING_ID}" ]; then
    echo "Muting finding: ${FINDING_ID}"
    gcloud scc findings set-mute "${FINDING_ID}" \
        --mute=MUTED \
        --mute_reason="Reviewed - bucket ACL is intentional"
else
    echo "No findings to mute."
fi

# -----------------------------------------------------------
# 4. Bulk mute findings (using a mute rule)
# -----------------------------------------------------------
echo ""
echo "=== Creating bulk mute rule ==="
gcloud scc mute_configs create "bulk-mute-public-buckets" \
    --organization="${ORG_ID}" \
    --description="Mute all public bucket ACL findings" \
    --filter="category='PUBLIC_BUCKET_ACL'" \
    --mute_duration="7d"

# -----------------------------------------------------------
# 5. List mute configs
# -----------------------------------------------------------
echo ""
echo "=== Listing mute configs ==="
gcloud scc mute_configs list \
    "organizations/${ORG_ID}" \
    --format="table(name,description,filter)"

# -----------------------------------------------------------
# 6. List findings by severity
# -----------------------------------------------------------
echo ""
echo "=== Findings by severity ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="severity='HIGH' OR severity='CRITICAL'" \
    --format="table(name,category,severity,resource_name)" \
    --limit=10

# -----------------------------------------------------------
# 7. Export findings to BigQuery
# -----------------------------------------------------------
echo ""
echo "=== Exporting findings to BigQuery ==="
# Create BigQuery dataset for findings
bq --project_id="${PROJECT_ID}" \
    --dataset_location="${REGION}" \
    --use_legacy_sql=false \
    --query="CREATE SCHEMA IF NOT EXISTS scc_findings"

gcloud scc findings export \
    --organization="${ORG_ID}" \
    --bigquery-dataset="projects/${PROJECT_ID}/datasets/scc_findings" \
    --log-filter="severity>=HIGH"

# -----------------------------------------------------------
# 8. List findings by resource type
# -----------------------------------------------------------
echo ""
echo "=== Findings by resource type ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="resource.type='CLOUD_STORAGE_BUCKET'" \
    --format="table(name,category,severity)" \
    --limit=10

# -----------------------------------------------------------
# 9. List findings by category
# -----------------------------------------------------------
echo ""
echo "=== Findings by category ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="category in ('OPEN_FIREWALL', 'PUBLIC_BUCKET_ACL', 'PUBLIC_SQL_INSTANCE', 'SSL_NOT_ENFORCED')" \
    --format="table(name,category,severity)" \
    --limit=20

# -----------------------------------------------------------
# 10. List findings by time range
# -----------------------------------------------------------
echo ""
echo "=== Findings from last 24 hours ==="
gcloud scc findings list \
    "organizations/${ORG_ID}" \
    --filter="event_time>=\"2024-01-01T00:00:00Z\" AND event_time<=\"2024-01-31T23:59:59Z\"" \
    --format="table(name,category,severity)" \
    --limit=20

echo ""
echo "=== Done ==="