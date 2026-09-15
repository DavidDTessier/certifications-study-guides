#!/bin/bash
# ============================================================
# Section 4: Managing Operations — Log Sinks
# ============================================================
# Cloud Logging allows you to export logs to various destinations.
# Log sinks aggregate logs from multiple sources and route them
# to external systems for analysis.
#
# Key destinations:
#   - BigQuery (for analysis and compliance reporting)
#   - Cloud Storage (for archival and compliance)
#   - Cloud Pub/Sub (for real-time processing)
#   - Cloud Logging buckets (for retention)
#
# Sinks can be:
#   - Org-level: aggregate from entire organization
#   - Folder-level: aggregate from folder and children
#   - Project-level: aggregate from project
#   - Log bucket: intercepting sink (prevents downstream sinks)
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
PROJECT_ID="${2:-security-engineer-demo}"
REGION="${3:-us-central1}"

echo "=== Log Sinks Configuration ==="
echo "Organization: ${ORG_ID}"
echo "Project:      ${PROJECT_ID}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    logging.googleapis.com \
    bigquery.googleapis.com \
    pubsub.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create BigQuery dataset for audit logs
# -----------------------------------------------------------
echo ""
echo "=== Creating BigQuery dataset for audit logs ==="
bq --project_id="${PROJECT_ID}" \
    --dataset_location="${REGION}" \
    --use_legacy_sql=false \
    --query="CREATE SCHEMA IF NOT EXISTS audit_logs"

bq --project_id="${PROJECT_ID}" \
    --dataset_location="${REGION}" \
    --use_legacy_sql=false \
    --query="CREATE SCHEMA IF NOT EXISTS scc_findings"

# -----------------------------------------------------------
# 3. Create Pub/Sub topic for real-time log processing
# -----------------------------------------------------------
echo ""
echo "=== Creating Pub/Sub topic for log processing ==="
gcloud pubsub topics create security-logs-realtime \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 4. Create Cloud Storage bucket for log archival
# -----------------------------------------------------------
echo ""
echo "=== Creating Cloud Storage bucket for log archival ==="
gsutil mb -p "${PROJECT_ID}" -l "${REGION}" "gs://audit-logs-${PROJECT_ID}/"

# -----------------------------------------------------------
# 5. Create Org-level log sink to BigQuery (with --include-children)
# -----------------------------------------------------------
echo ""
echo "=== Creating Org-level log sink to BigQuery ==="
gcloud logging sinks create audit-logs-to-bigquery \
    --organization="${ORG_ID}" \
    --destination="bigquery.googleapis.com/projects/${PROJECT_ID}/datasets/audit_logs" \
    --log-filter='logName="projects/*/logs/cloudaudit.googleapis.com%2Factivity" OR logName="projects/*/logs/cloudaudit.googleapis.com%2Fdata_access" OR logName="projects/*/logs/cloudaudit.googleapis.com%2Fsystem_event"' \
    --include-children \
    --description="Export all audit logs to BigQuery for compliance analysis"

# -----------------------------------------------------------
# 6. Create Folder-level log sink (for regulated workloads)
# -----------------------------------------------------------
echo ""
echo "=== Creating Folder-level log sink ==="
# Replace with actual folder ID
FOLDER_ID="123456789"

gcloud logging sinks create regulated-logs-to-pubsub \
    --folder="${FOLDER_ID}" \
    --destination="pubsub.googleapis.com/projects/${PROJECT_ID}/topics/security-logs-realtime" \
    --log-filter='severity>=NOTICE' \
    --include-children \
    --description="Export regulated workload logs to Pub/Sub for real-time processing"

# -----------------------------------------------------------
# 7. Create Project-level log sink to Cloud Storage
# -----------------------------------------------------------
echo ""
echo "=== Creating Project-level log sink to Cloud Storage ==="
gcloud logging sinks create project-logs-to-gcs \
    --project="${PROJECT_ID}" \
    --destination="storage.googleapis.com/audit-logs-${PROJECT_ID}/" \
    --log-filter='severity>=WARNING' \
    --description="Export project logs to Cloud Storage for archival"

# -----------------------------------------------------------
# 8. Create an intercepting log sink (prevents downstream sinks)
# -----------------------------------------------------------
echo ""
echo "=== Creating intercepting log sink ==="
gcloud logging sinks create intercepting-sink \
    --project="${PROJECT_ID}" \
    --destination="logging.googleapis.com/projects/${PROJECT_ID}/logs/intercepted" \
    --log-filter='severity=ERROR' \
    --intercept \
    --description="Intercept all ERROR logs to prevent downstream processing"

# -----------------------------------------------------------
# 9. Verify all sinks
# -----------------------------------------------------------
echo ""
echo "=== Listing all log sinks ==="
gcloud logging sinks list \
    --project="${PROJECT_ID}" \
    --format="table(name,destination,filter,includeChildren,intercept)"

echo ""
echo "=== Listing org-level sinks ==="
gcloud logging sinks list \
    --organization="${ORG_ID}" \
    --format="table(name,destination,filter,includeChildren)"

echo ""
echo "=== Listing folder-level sinks ==="
gcloud logging sinks list \
    --folder="${FOLDER_ID}" \
    --format="table(name,destination,filter,includeChildren)"

# -----------------------------------------------------------
# 10. Update a sink's filter
# -----------------------------------------------------------
echo ""
echo "=== Updating sink filter ==="
gcloud logging sinks update audit-logs-to-bigquery \
    --project="${PROJECT_ID}" \
    --log-filter='logName="projects/*/logs/cloudaudit.googleapis.com%2Factivity" OR logName="projects/*/logs/cloudaudit.googleapis.com%2Fdata_access" OR logName="projects/*/logs/cloudaudit.googleapis.com%2Fsystem_event" OR logName="projects/*/logs/cloudaudit.googleapis.com%2Fpolicy"' \
    --description="Export all audit logs including policy changes to BigQuery"

# -----------------------------------------------------------
# 11. Delete a sink
# -----------------------------------------------------------
echo ""
echo "=== Deleting a sink (example) ==="
# gcloud logging sinks delete intercepting-sink --project="${PROJECT_ID}"

echo ""
echo "=== Done ==="
echo "Log sinks configured for BigQuery, Pub/Sub, and Cloud Storage"