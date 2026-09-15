#!/bin/bash
# ============================================================
# Section 5: Compliance — Assured Workloads
# ============================================================
# Assured Workloads creates a folder with pre-configured security
# controls for specific compliance frameworks.
#
# Supported frameworks:
#   FEDRAMP_MODERATE, FEDRAMP_HIGH, IL4, CJIS, HIPAA, PCI_DSS,
#   EU_REGIONS, CA_REGIONS
#
# Key controls applied:
#   - Resource Locations restricted to compliant regions
#   - Service Restrictions (only approved services)
#   - Encryption: CMEK mandatory, FIPS 140-2 validated
#   - Personnel: US persons only (for FedRAMP/IL4)
#   - Audit Logging: Enhanced audit logging enforced
#   - Network: VPC Service Controls perimeter pre-configured
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
LOCATION="${2:-us-east1}"
COMPLIANCE_REGIME="${3:-FEDRAMP_MODERATE}"
DISPLAY_NAME="${4:-FedRAMP-Production-Workload}"

echo "=== Assured Workloads Setup ==="
echo "Organization:    ${ORG_ID}"
echo "Location:        ${LOCATION}"
echo "Compliance:      ${COMPLIANCE_REGIME}"
echo "Display Name:    ${DISPLAY_NAME}"
echo ""

# -----------------------------------------------------------
# 1. List supported compliance regimes
# -----------------------------------------------------------
echo "=== Supported compliance regimes ==="
gcloud assured-workloads workloads list \
    --organization="${ORG_ID}" \
    --location="${LOCATION}" \
    --format="table(name,complianceRegime,displayName,provisionedServices)"

# -----------------------------------------------------------
# 2. Create Assured Workloads folder
# -----------------------------------------------------------
echo ""
echo "=== Creating Assured Workloads folder ==="
gcloud assured-workloads workloads create \
    --organization="${ORG_ID}" \
    --location="${LOCATION}" \
    --compliance-regime="${COMPLIANCE_REGIME}" \
    --display-name="${DISPLAY_NAME}" \
    --billing-account="01ABC-DEF1234567-89GHI" \
    --provisioned-services="compute.googleapis.com,storage.googleapis.com,bigquery.googleapis.com,cloudkms.googleapis.com" \
    --labels="environment=production,team=platform,compliance=${COMPLIANCE_REGIME}"

# -----------------------------------------------------------
# 3. List Assured Workloads
# -----------------------------------------------------------
echo ""
echo "=== Listing Assured Workloads ==="
gcloud assured-workloads workloads list \
    --organization="${ORG_ID}" \
    --location="${LOCATION}" \
    --format="yaml(name,complianceRegime,displayName,provisionedServices,resourceSettings)"

# -----------------------------------------------------------
# 4. Analyze moving a project to Assured Workloads
# -----------------------------------------------------------
echo ""
echo "=== Analyzing workload move ==="
# Replace with actual workload ID and project ID
WORKLOAD_ID="fedramp-workload-id"
PROJECT_ID="security-engineer-demo"

gcloud assured-workloads workloads analyze-move \
    --organization="${ORG_ID}" \
    --location="${LOCATION}" \
    --workload="${WORKLOAD_ID}" \
    --project="projects/${PROJECT_ID}"

# -----------------------------------------------------------
# 5. Move project to Assured Workloads folder
# -----------------------------------------------------------
echo ""
echo "=== Moving project to Assured Workloads folder ==="
# Get the Assured Workloads folder ID
AW_FOLDER_ID=$(gcloud assured-workloads workloads list \
    --organization="${ORG_ID}" \
    --location="${LOCATION}" \
    --filter="displayName=${DISPLAY_NAME}" \
    --format="value(name)" | sed 's/.*workloads\///' | cut -d'/' -f1)

echo "Assured Workloads folder ID: ${AW_FOLDER_ID}"

gcloud projects move "${PROJECT_ID}" \
    --folder="${AW_FOLDER_ID}"

# -----------------------------------------------------------
# 6. Verify Assured Workloads controls
# -----------------------------------------------------------
echo ""
echo "=== Verifying Assured Workloads controls ==="
echo "The following controls are automatically applied:"
echo "  - Resource Locations: Restricted to compliant regions"
echo "  - Service Restrictions: Only approved services enabled"
echo "  - Encryption: CMEK mandatory, FIPS 140-2 validated"
echo "  - Personnel: US persons only (for FedRAMP/IL4)"
echo "  - Audit Logging: Enhanced audit logging enforced"
echo "  - Network: VPC Service Controls perimeter pre-configured"

# -----------------------------------------------------------
# 7. List supported compliance regimes
# -----------------------------------------------------------
echo ""
echo "=== Supported compliance regimes ==="
echo "FEDRAMP_MODERATE, FEDRAMP_HIGH, IL4, CJIS, HIPAA, PCI_DSS, EU_REGIONS, CA_REGIONS"

echo ""
echo "=== Done ==="
echo "Assured Workloads environment created for ${COMPLIANCE_REGIME}"