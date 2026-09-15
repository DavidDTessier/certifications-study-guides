#!/bin/bash
# ============================================================
# Section 2: Securing Communications — VPC Service Controls
# ============================================================
# VPC Service Controls create security perimeters around
# sensitive GCP resources to prevent data exfiltration.
#
# Key features:
#   - Data loss prevention within perimeter
#   - Regulatory compliance enforcement
#   - Access level integration
#   - Service bridge for cross-perimeter communication
#
# Prerequisites:
#   - Organization ID
#   - Access Context Manager policy (or perimeters auto-create one)
# ============================================================

set -euo pipefail

ORG_ID="${1:?Usage: $0 <ORG_ID>}"
PROJECT_ID="${2:-security-engineer-demo}"
PERIMETER_NAME="${3:-prod-perimeter}"

echo "=== VPC Service Controls Setup ==="
echo "Organization:  ${ORG_ID}"
echo "Project:       ${PROJECT_ID}"
echo "Perimeter:     ${PERIMETER_NAME}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    accesscontextmanager.googleapis.com \
    vpcaccess.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create access policy (if not exists)
# -----------------------------------------------------------
echo ""
echo "=== Creating Access Context Manager policy ==="
POLICY_ID=$(gcloud access-context-manager policies create "${PERIMETER_NAME}-policy" \
    --organization="${ORG_ID}" \
    --title="${PERIMETER_NAME}-access-policy" \
    --format="value(name)" 2>/dev/null || \
    gcloud access-context-manager policies list \
        --organization="${ORG_ID}" \
        --format="value(name)" | head -1)

echo "Access policy: ${POLICY_ID}"

# -----------------------------------------------------------
# 3. Create access levels for the policy
# -----------------------------------------------------------
echo ""
echo "=== Creating access levels ==="

# Corporate network access level
cat > corp-level.yaml <<EOF
- name: ${POLICY_ID}/accessLevels/corp_net
  title: Corporate Network Access
  description: Access from corporate network only
  basic:
    combiningFunction: AND
    conditions:
      - ipSubnetworks:
        - 203.0.113.0/24
        - 198.51.100.0/24
EOF

gcloud access-context-manager levels update \
    --source-file=corp-level.yaml \
    --policy="${POLICY_ID}" \
    --etag="" 2>/dev/null || \
    gcloud access-context-manager levels create corp-net \
        --title="Corporate Network Access" \
        --basic-level-spec=corp-level.yaml \
        --policy="${POLICY_ID}"

# -----------------------------------------------------------
# 4. Create service perimeter (dry-run first to validate)
# -----------------------------------------------------------
echo ""
echo "=== Dry-run: Creating service perimeter ==="
gcloud access-context-manager perimeters dry-run create "${PERIMETER_NAME}" \
    --title="${PERIMETER_NAME}" \
    --perimeter-type=REGULAR \
    --perimeter-resources="projects/${PROJECT_ID}" \
    --perimeter-restricted-services="storage.googleapis.com,bigquery.googleapis.com,compute.googleapis.com" \
    --policy="${POLICY_ID}"

# -----------------------------------------------------------
# 5. Create ingress/egress policies
# -----------------------------------------------------------
echo ""
echo "=== Creating ingress policy (allow from corp net) ==="
cat > ingress-policy.yaml <<EOF
ingressTo:
  operations:
  - operator: OR
    configs:
    - serviceName: storage.googleapis.com
      methodSelectors:
      - method: storage.objects.get
      - method: storage.objects.list
ingressFrom:
  sources:
  - accessLevel: ${POLICY_ID}/accessLevels/corp_net
  - sources:
    - resourceSelector:
        resources:
        - projects/${PROJECT_ID}
EOF

echo "=== Creating egress policy (allow to GCP APIs only) ==="
cat > egress-policy.yaml <<EOF
egressTo:
  operations:
  - operator: OR
    configs:
    - serviceName: storage.googleapis.com
      methodSelectors:
      - method: storage.objects.get
      - method: storage.objects.list
    - serviceName: bigquery.googleapis.com
      methodSelectors:
      - method: bigquery.jobs.create
  resources:
  - projects/${PROJECT_ID}
egressFrom:
  sources:
  - accessLevel: ${POLICY_ID}/accessLevels/corp_net
EOF

# -----------------------------------------------------------
# 6. Create the actual service perimeter
# -----------------------------------------------------------
echo ""
echo "=== Creating service perimeter ==="
gcloud access-context-manager perimeters create "${PERIMETER_NAME}" \
    --title="${PERIMETER_NAME}" \
    --perimeter-type=REGULAR \
    --perimeter-resources="projects/${PROJECT_ID}" \
    --perimeter-restricted-services="storage.googleapis.com,bigquery.googleapis.com,compute.googleapis.com" \
    --perimeter-ingress-policies=ingress-policy.yaml \
    --perimeter-egress-policies=egress-policy.yaml \
    --policy="${POLICY_ID}"

# -----------------------------------------------------------
# 7. Add access level for specific services
# -----------------------------------------------------------
echo ""
echo "=== Setting VPC accessible services ==="
gcloud access-context-manager perimeters update "${PERIMETER_NAME}" \
    --policy="${POLICY_ID}" \
    --enable-vpc-accessible-services \
    --vpc-allowed-services=all

# -----------------------------------------------------------
# 8. Verify perimeter
# -----------------------------------------------------------
echo ""
echo "=== Verifying perimeter ==="
gcloud access-context-manager perimeters describe "${PERIMETER_NAME}" \
    --policy="${POLICY_ID}" \
    --format="yaml(name,title,status,ingressPolicies,egressPolicies)"

# -----------------------------------------------------------
# 9. Verify resources are within perimeter
# -----------------------------------------------------------
echo ""
echo "=== Verifying service perimeter membership ==="
gcloud resource-manager projects describe "${PROJECT_ID}" \
    --format="value(name,projectId)"

echo ""
echo "=== Done ==="
echo "Perimeter '${PERIMETER_NAME}' is active for project ${PROJECT_ID}"
echo "Restricted services: storage, bigquery, compute"
echo "Allowed ingress from: corporate network (203.0.113.0/24, 198.51.100.0/24)"
