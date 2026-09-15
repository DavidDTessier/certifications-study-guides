#!/bin/bash
# ============================================================
# Section 3: Data Protection — DLP Job Trigger Example
# ============================================================
# Creates a DLP job trigger for continuous scanning of Cloud Storage buckets.
# Triggers can be time-based, storage event-based, or Pub/Sub based.
# Uses: Data discovery, sensitive data detection, automated redaction
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
REGION="${2:-us-central1}"
BUCKET="${3:-gs://sensitive-data-bucket}"
NOTIFICATION="${4:-projects/${PROJECT_ID}}/topics/dlp-notifications}"
BIGQUERY="${5:-projects/${PROJECT_ID}}/datasets/dlp_findings}"

echo "=== DLP Job Trigger for Continuous Scanning ==="
echo "Project:      ${PROJECT_ID}"
echo "Region:       ${REGION}"
echo "Bucket:       ${BUCKET}"
echo "Notification: ${NOTIFICATION}"
echo ""

# -----------------------------------------------------------
# 1. Create a DLP config JSON file for job triggers
# -----------------------------------------------------------
cat > dlp-config.json <<'EOF'
{
  "infoTypes": [
    {"name": "EMAIL_ADDRESS"},
    {"name": "PHONE_NUMBER"},
    {"name": "CREDIT_CARD_NUMBER"},
    {"name": "US_SOCIAL_SECURITY_NUMBER"}
  ],
  "minLikelihood": "LIKELY",
  "includeQuote": true,
  "inspectTemplate": {
    "inspectConfig": {
      "infoTypes": [
        {"name": "EMAIL_ADDRESS"},
        {"name": "PHONE_NUMBER"},
        {"name": "CREDIT_CARD_NUMBER"}
      ],
      "minLikelihood": "LIKELY",
      "includeQuote": true
    },
    "action": {
      "saveFindingsToBigQuery": {
        "datasetId": "dlp_findings",
        "projectId": "PROJECT_ID_PLACEHOLDER"
      }
    }
  }
}
EOF

# Replace placeholder with actual project ID
sed -i "s/PROJECT_ID_PLACEHOLDER/${PROJECT_ID}/g" dlp-config.json

echo "=== DLP config file created ==="
cat dlp-config.json
echo ""

# -----------------------------------------------------------
# 2. Create the DLP job trigger (time-based, daily at 2am)
# -----------------------------------------------------------
echo ""
echo "=== Creating DLP job trigger ==="
gcloud dlp job-triggers create daily-sensitive-data-scan \
    --project="${PROJECT_ID}" \
    --display-name="Daily Sensitive Data Scan" \
    --inspect-config-file="dlp-config.json" \
    --actions='{"saveFindingsToBigQuery":{"datasetId":"dlp_findings"}}' \
    --triggers=timespan_start_time>day \
    --schedule="0 2 * * *" \
    --region="${REGION}"

# -----------------------------------------------------------
# 3. Update the job trigger with additional settings
# -----------------------------------------------------------
echo ""
echo "=== Updating job trigger ==="
gcloud dlp job-triggers update daily-sensitive-data-scan \
    --project="${PROJECT_ID}" \
    --inspect-config-file="dlp-config.json" \
    --min-likelihood=POSSIBLE \
    --max-findings-per-instance=100 \
    --notification-topic="${NOTIFICATION}"

# -----------------------------------------------------------
# 4. Verify the job trigger
# -----------------------------------------------------------
echo ""
echo "=== Verifying job trigger ==="
gcloud dlp job-triggers describe daily-sensitive-data-scan \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --format="yaml(name,displayName,state,createTime,updateTime)"

# -----------------------------------------------------------
# 5. Test trigger (manual run)
# -----------------------------------------------------------
echo ""
echo "=== Running a one-shot DLP scan ==="
gcloud dlp jobs create \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --bucket="${BUCKET}" \
    --info-types="EMAIL_ADDRESS,PHONE_NUMBER,CREDIT_CARD_NUMBER" \
    --include-quote \
    --min-likelihood=POSSIBLE \
    --output-storage="gs://dlp-findings-bucket/findings/"

echo ""
echo "=== Done ==="