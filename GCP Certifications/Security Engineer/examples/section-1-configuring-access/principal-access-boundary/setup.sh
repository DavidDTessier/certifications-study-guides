#!/bin/bash
# ============================================================
# Section 1: Configuring Access — Principal Access Boundary
# ============================================================
# This script provides gcloud command equivalents for the
# Principal Access Boundary (PAB) Terraform example.
#
# PAB limits the scope of IAM roles a principal can use.
# It prevents over-privileged service accounts from accessing
# resources outside their designated boundary.
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"

echo "=== Principal Access Boundary Setup ==="
echo "Project: ${PROJECT_ID}"
echo "Organization: ${ORG_ID}"
echo ""

# -----------------------------------------------------------
# 1. Create service account
# -----------------------------------------------------------
echo "=== Creating service account ==="
gcloud iam service-accounts create "data-reader-sa" \
    --project="${PROJECT_ID}" \
    --display-name="Data Reader Service Account" \
    --description="Reads data from approved datasets only"

# -----------------------------------------------------------
# 2. Grant Editor role to SA (PAB will limit scope)
# -----------------------------------------------------------
echo ""
echo "=== Granting Editor role (will be limited by PAB) ==="
gcloud projects add-iam-policy-binding "${PROJECT_ID}" \
    --member="serviceAccount:data-reader-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --role="roles/editor"

# -----------------------------------------------------------
# 3. Create PAB policy at project level
#    Note: PAB is configured via API (beta) as gcloud support
#    is limited. This demonstrates the API approach.
# -----------------------------------------------------------
echo ""
echo "=== Creating Principal Access Boundary policy ==="
# PAB requires the accesscontextmanager API and beta gcloud commands
gcloud services enable accesscontextmanager.googleapis.com \
    --project="${PROJECT_ID}"

# Create PAB spec using gcloud (beta)
gcloud beta projects access-boundary-policies create "analytics-boundary" \
    --project="${PROJECT_ID}" \
    --spec='{
      "rules": [
        {
          "availableResources": [
            "//cloudresourcemanager.googleapis.com/projects/'${PROJECT_ID}'"
          ],
          "availablePermissions": [
            "bigquery.datasets.get",
            "bigquery.tables.get",
            "bigquery.tables.list",
            "bigquery.jobs.create",
            "storage.objects.get",
            "storage.objects.list"
          ],
          "availabilityConditions": {
            "expression": "resource.labels[\"team\"] == \"analytics\""
          },
          "principals": [
            "principal://iam.googleapis.com/projects/'${PROJECT_ID}'/serviceAccounts/data-reader-sa@'${PROJECT_ID}'.iam.gserviceaccount.com"
          ]
        }
      ]
    }' \
    --display-name="Analytics Boundary" \
    --description="Limits data-reader-sa to analytics resources only"

# -----------------------------------------------------------
# 4. Attach PAB to the service account
# -----------------------------------------------------------
echo ""
echo "=== Attaching PAB to service account ==="
gcloud beta iam service-accounts set-access-boundary \
    "data-reader-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --project="${PROJECT_ID}" \
    --access-boundary='{
      "rules": [
        {
          "availableResources": [
            "//bigquery.googleapis.com/projects/'${PROJECT_ID}'/datasets/*",
            "//storage.googleapis.com/b/*"
          ],
          "availablePermissions": [
            "bigquery.datasets.get",
            "bigquery.tables.get",
            "bigquery.tables.list",
            "storage.objects.get",
            "storage.objects.list"
          ],
          "availabilityConditions": {
            "expression": "resource.labels[\"team\"] == \"analytics\""
          }
        }
      ]
    }'

# -----------------------------------------------------------
# 5. Verify PAB configuration
# -----------------------------------------------------------
echo ""
echo "=== Verifying PAB configuration ==="
gcloud beta iam service-accounts get-access-boundary \
    "data-reader-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --project="${PROJECT_ID}"

echo ""
echo "=== Verifying PAB policy ==="
gcloud beta projects access-boundary-policies describe "analytics-boundary" \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 6. Test: List what resources the SA can access (conceptual)
# -----------------------------------------------------------
echo ""
echo "=== Testing PAB enforcement ==="
echo "The data-reader-sa now has Editor role but can ONLY access:"
echo "  - BigQuery datasets with label team=analytics"
echo "  - Storage buckets with label team=analytics"
echo "All other Editor permissions are blocked by the PAB."

echo ""
echo "=== Done ==="
echo "Principal Access Boundary configured for data-reader-sa"
echo "Scope limited to analytics resources only"
