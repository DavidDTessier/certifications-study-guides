#!/bin/bash
# ============================================================
# Section 1: Configuring Access — IAM Conditions Bash Equivalent
# ============================================================
# This script provides gcloud command equivalents for the
# IAM Conditions Terraform examples including:
#   - Time-based access conditions
#   - IP-restricted access conditions
#   - Resource-name-based conditions
#   - Service account impersonation with conditions
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"

echo "=== IAM Conditions Setup ==="
echo "Project: ${PROJECT_ID}"
echo "Organization: ${ORG_ID}"
echo ""

# Enable required APIs
echo "=== Enabling required APIs ==="
gcloud services enable \
    iam.googleapis.com \
    cloudresourcemanager.googleapis.com \
    iamcredentials.googleapis.com \
    sts.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 1. Create service account for conditions demo
# -----------------------------------------------------------
echo ""
echo "=== Creating service account ==="
gcloud iam service-accounts create "workload-sa" \
    --project="${PROJECT_ID}" \
    --display-name="Workload Service Account"

# -----------------------------------------------------------
# 2. Create workload identity pool (for impersonation conditions)
# -----------------------------------------------------------
echo ""
echo "=== Creating workload identity pool ==="
gcloud iam workload-identity-pools create "github-actions-pool" \
    --project="${PROJECT_ID}" \
    --display-name="GitHub Actions Pool" \
    --enabled

# -----------------------------------------------------------
# 3. Time-based access condition (business hours only)
#    gcloud equivalent: IAM condition on project IAM binding
# -----------------------------------------------------------
echo ""
echo "=== Creating time-based IAM condition ==="
# Note: IAM conditions with time constraints are applied via
# gcloud projects add-iam-policy-binding with condition
gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
    --member="user:dev-team@example.com" \
    --role="roles/editor" \
    --condition-title="business-hours-only" \
    --condition-description="Allow access only during business hours (Mon-Fri 09:00-17:00 UTC)" \
    --condition-expression='request.time.getHours("UTC") >= 9 && request.time.getHours("UTC") < 17 && request.time.getDayOfWeek("UTC") >= 1 && request.time.getDayOfWeek("UTC") <= 5'

echo "Time-based condition applied: Editor role for dev-team@example.com (business hours only)"

# -----------------------------------------------------------
# 4. IP-restricted access condition
# -----------------------------------------------------------
echo ""
echo "=== Creating IP-restricted IAM condition ==="
gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
    --member="group:admins@example.com" \
    --role="roles/compute.admin" \
    --condition-title="corporate-ip-only" \
    --condition-description="Restrict access to corporate IP ranges" \
    --condition-expression='request.auth.claims.ip_addr in ["203.0.113.0/24", "198.51.100.0/24"]'

echo "IP-restricted condition applied: compute.admin for admins@example.com (corporate IP only)"

# -----------------------------------------------------------
# 5. Resource-name-based condition (no prod deletion)
# -----------------------------------------------------------
echo ""
echo "=== Creating resource-name-based IAM condition ==="
gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
    --member="serviceAccount:workload-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --role="roles/storage.objectAdmin" \
    --condition-title="no-prod-resources" \
    --condition-description="Deny deletion of resources with prod- prefix" \
    --condition-expression="!resource.name.startsWith('projects/${PROJECT_ID}/buckets/prod-')"

echo "Resource-name condition applied: storage.objectAdmin for workload-sa (no prod- prefix)"

# -----------------------------------------------------------
# 6. Service account impersonation with conditions
# -----------------------------------------------------------
echo ""
echo "=== Granting service account token creator with condition ==="
gcloud iam service-accounts add-iam-policy-binding \
    "workload-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --project="${PROJECT_ID}" \
    --role="roles/iam.serviceAccountTokenCreator" \
    --member="principalSet://iam.googleapis.com/locations/global/workloadIdentityPools/projects/${PROJECT_ID}/workloadIdentityPools/github-actions-pool/*"

# Add condition via IAM policy modify (advanced - uses beta)
gcloud beta iam service-accounts add-iam-policy-binding \
    "workload-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --project="${PROJECT_ID}" \
    --role="roles/iam.serviceAccountTokenCreator" \
    --member="principalSet://iam.googleapis.com/locations/global/workloadIdentityPools/projects/${PROJECT_ID}/workloadIdentityPools/github-actions-pool/*" \
    --condition-title="specific-identity-provider" \
    --condition-description="Only allow impersonation from GitHub Actions" \
    --condition-expression='"token.actions.githubusercontent.com" in principal.attribute["assertion.sub"]'

# -----------------------------------------------------------
# 7. Verify IAM bindings with conditions
# -----------------------------------------------------------
echo ""
echo "=== Verifying IAM policy bindings ==="
gcloud projects get-iam-policy "${PROJECT_ID}" \
    --filter="condition" \
    --format="table(binding.role,binding.members,condition.title,condition.expression)"

# List IAM conditions for a specific member
echo ""
echo "=== IAM conditions for workload-sa ==="
gcloud projects get-iam-policy "${PROJECT_ID}" \
    --flatten="bindings[].members" \
    --filter="bindings.members:serviceAccount:workload-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --format="table(bindings.role,bindings.members,bindings.condition.title,bindings.condition.expression)"

echo ""
echo "=== Done ==="
echo "IAM Conditions configured for project ${PROJECT_ID}"
echo "Conditions applied: time-based, IP-restricted, resource-name-based"
echo "Service account impersonation restricted to GitHub Actions pool"
