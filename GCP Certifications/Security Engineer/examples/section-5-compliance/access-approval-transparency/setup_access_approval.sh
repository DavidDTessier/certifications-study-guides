#!/bin/bash
# ============================================================
# Section 5: Compliance — Access Approval & Access Transparency
# ============================================================
# Access Transparency logs Google personnel actions on your data.
# Access Approval lets you explicitly approve/deny Google access.
#
# Key differences:
#   - Access Transparency: LOGS Google access (read-only, always on)
#   - Access Approval: APPROVE/DENY Google access (requires configuration)
#
# Required roles:
#   - roles/accessapproval.admin to approve/deny requests
#   - roles/accessapproval.approver to approve
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
PROJECT_ID="${2:-security-engineer-demo}"

echo "=== Access Approval & Access Transparency Setup ==="
echo "Organization: ${ORG_ID}"
echo "Project:      ${PROJECT_ID}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    accessapproval.googleapis.com \
    accesscontextmanager.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Grant Access Approval roles to security team
# -----------------------------------------------------------
echo ""
echo "=== Granting Access Approval roles to security team ==="
gcloud organizations add-iam-policy-binding "${ORG_ID}" \
    --member="group:security-team@example.com" \
    --role="roles/accessapproval.admin" \
    --condition="title=security-team-access" \
    --description="Grant security team access approval admin"

gcloud organizations add-iam-policy-binding "${ORG_ID}" \
    --member="group:security-team@example.com" \
    --role="roles/accessapproval.approver" \
    --description="Grant security team access approval approver"

# -----------------------------------------------------------
# 3. Enable Access Approval for all services
# -----------------------------------------------------------
echo ""
echo "=== Enabling Access Approval for all services ==="
gcloud access-approval settings update \
    --organization="${ORG_ID}" \
    --enrolled-services=all

# -----------------------------------------------------------
# 4. Configure notification Pub/Sub topic
# -----------------------------------------------------------
echo ""
echo "=== Configuring notification Pub/Sub topic ==="
gcloud pubsub topics create access-approval-notifications \
    --project="${PROJECT_ID}"

gcloud access-approval settings update \
    --organization="${ORG_ID}" \
    --notification-pubsub-topic="projects/${PROJECT_ID}/topics/access-approval-notifications"

# -----------------------------------------------------------
# 5. View Access Transparency logs
# -----------------------------------------------------------
echo ""
echo "=== Viewing Access Transparency logs ==="
echo "Access Transparency logs are delivered to Cloud Logging."
echo "Filter for access approval events:"
echo ""
gcloud logging read \
    "protoPayload.serviceName=accessapproval.googleapis.com" \
    --project="${PROJECT_ID}" \
    --format="json(protoPayload.serviceName,protoPayload.methodName,protoPayload.resourceName)" \
    --limit=10

# -----------------------------------------------------------
# 6. Approve an access request (simulated)
# -----------------------------------------------------------
echo ""
echo "=== Approving an access request ==="
# List pending requests
REQUEST_ID=$(gcloud access-approval requests list \
    --organization="${ORG_ID}" \
    --filter="state=PENDING" \
    --format="value(name)" \
    --limit=1)

if [ -n "${REQUEST_ID}" ]; then
    echo "Found pending request: ${REQUEST_ID}"
    gcloud access-approval requests approve "${REQUEST_ID}" \
        --organization="${ORG_ID}" \
        --approver-justification="Approved for production incident INC-2024-001"
    echo "Request approved."
else
    echo "No pending access requests found."
fi

# -----------------------------------------------------------
# 7. Deny an access request (simulated)
# -----------------------------------------------------------
echo ""
echo "=== Denying an access request ==="
REQUEST_ID=$(gcloud access-approval requests list \
    --organization="${ORG_ID}" \
    --filter="state=PENDING" \
    --format="value(name)" \
    --limit=1)

if [ -n "${REQUEST_ID}" ]; then
    echo "Denying request: ${REQUEST_ID}"
    gcloud access-approval requests dismiss "${REQUEST_ID}" \
        --organization="${ORG_ID}" \
        --dismiss-reason="Not authorized per security policy"
    echo "Request denied."
else
    echo "No pending access requests to deny."
fi

# -----------------------------------------------------------
# 8. View access approval settings
# -----------------------------------------------------------
echo ""
echo "=== Viewing access approval settings ==="
gcloud access-approval settings describe \
    --organization="${ORG_ID}" \
    --format="yaml(name,enrolledServices,notificationPubsubTopic)"

# -----------------------------------------------------------
# 9. Export access approval logs for audit
# -----------------------------------------------------------
echo ""
echo "=== Exporting access approval logs to BigQuery ==="
gcloud logging sinks create access-approval-logs \
    --project="${PROJECT_ID}" \
    --destination="bigquery.googleapis.com/projects/${PROJECT_ID}/datasets/audit_logs" \
    --log-filter='logName="projects/PROJECT_ID/logs/cloudaudit.googleapis.com%2Factivity" AND protoPayload.serviceName="accessapproval.googleapis.com"' \
    --description="Export access approval logs to BigQuery for audit"

echo ""
echo "=== Done ==="
echo "Access Approval is enabled for all services in organization ${ORG_ID}"
echo "Security team can approve/deny Google access requests"
echo "All access is logged to Cloud Logging for audit"