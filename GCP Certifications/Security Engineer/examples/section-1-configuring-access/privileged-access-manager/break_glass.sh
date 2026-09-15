#!/bin/bash
# ============================================================
# Section 1: Configuring Access — Privileged Access Manager
# ============================================================
# Privileged Access Manager (PAM) provides just-in-time (JIT)
# elevation for emergency/break-glass access scenarios.
#
# Key concepts:
#   - Privileged roles require approval to activate
#   - Temporary elevation with automatic expiration
#   - Approval workflows via Pub/Sub notifications
#   - Audit trail of all elevation requests
# ============================================================

set -euo pipefail

ORG_ID="${1:?Usage: $0 <ORG_ID>}"
PROJECT_ID="${2:-security-engineer-demo}"
ROLE="${3:-roles/owner}"
DURATION="${4:-3600s}"  # Default 1 hour

echo "=== Privileged Access Manager — Break-Glass Example ==="
echo "Organization:  ${ORG_ID}"
echo "Project:       ${PROJECT_ID}"
echo "Role:          ${ROLE}"
echo "Duration:      ${DURATION}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling APIs ==="
gcloud services enable \
    privilegedaccessmanager.googleapis.com \
    cloudresourcemanager.googleapis.com \
    pubsub.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create a Pub/Sub topic for approval notifications
# -----------------------------------------------------------
echo ""
echo "=== Creating Pub/Sub notification topic ==="
gcloud pubsub topics create pam-approval-notifications \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 3. Create a Privileged Access Role
# -----------------------------------------------------------
echo ""
echo "=== Creating Privileged Access Role ==="
gcloud pam roles create break-glass-owner \
    --organization="${ORG_ID}" \
    --role="${ROLE}" \
    --duration="${DURATION}" \
    --notification-endpoint="projects/${PROJECT_ID}/topics/pam-approval-notifications" \
    --display-name="Break-Glass Owner Access"

# -----------------------------------------------------------
# 4. Create an access target for the project
# -----------------------------------------------------------
echo ""
echo "=== Creating Privileged Access Target ==="
gcloud pam targets create project-access \
    --organization="${ORG_ID}" \
    --target-resource="projects/${PROJECT_ID}" \
    --display-name="Production Project Access"

# -----------------------------------------------------------
# 5. Request elevation (simulated break-glass)
# -----------------------------------------------------------
echo ""
echo "=== Requesting Privileged Access ==="
gcloud pam access-requests create project-access \
    --organization="${ORG_ID}" \
    --role="${ROLE}" \
    --reason="Production incident INC-2024-001 — require immediate owner access" \
    --duration="${DURATION}"

# -----------------------------------------------------------
# 6. Approve the request (as approver)
# -----------------------------------------------------------
echo ""
echo "=== Approving Access Request ==="
# List pending requests
REQUEST_ID=$(gcloud pam access-requests list \
    --organization="${ORG_ID}" \
    --filter="state=PENDING" \
    --format="value(name)" | head -1)

if [ -n "${REQUEST_ID}" ]; then
    gcloud pam access-requests approve "${REQUEST_ID}" \
        --organization="${ORG_ID}" \
        --approver-justification="Approved by security on-call for incident response"
    echo "Access request ${REQUEST_ID} approved."
else
    echo "No pending access requests found."
fi

# -----------------------------------------------------------
# 7. Verify active grants
# -----------------------------------------------------------
echo ""
echo "=== Active Grants ==="
gcloud pam grants list \
    --organization="${ORG_ID}" \
    --filter="state=ACTIVE" \
    --format="table(name,role,state,expireTime)"

# -----------------------------------------------------------
# 8. Revoke access manually (if needed before expiry)
# -----------------------------------------------------------
echo ""
echo "=== To revoke early: ==="
echo "gcloud pam grants revoke GRANT_ID --organization=${ORG_ID}"

echo ""
echo "=== Done ==="
