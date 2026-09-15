#!/bin/bash
# ============================================================
# Section 5: Compliance — Organization Policies & Data Regionalization
# ============================================================
# Organization policies enforce restrictions across the resource
# hierarchy. This example demonstrates:
#   - Resource location constraints (data residency)
#   - Domain restrictions
#   - Custom constraints
#   - Resource liens
# ============================================================

set -euo pipefail

ORG_ID="${1:-123456789012}"
PROJECT_ID="${2:-security-engineer-demo}"

echo "=== Organization Policies & Data Regionalization ==="
echo "Organization: ${ORG_ID}"
echo "Project:      ${PROJECT_ID}"
echo ""

# -----------------------------------------------------------
# 1. Set resource locations policy (EU regions for GDPR)
# -----------------------------------------------------------
echo "=== Setting resource locations policy (EU regions for GDPR) ==="
cat > eu-policy.yaml <<'EOF'
constraint: constraints/gcp.resourceLocations
listPolicy:
  allowedValues:
    - europe-west1
    - europe-west2
    - europe-west3
    - europe-west4
    - europe-west6
    - europe-north1
    - europe-southwest1
EOF

gcloud resource-manager org-policies set-policy \
    --organization="${ORG_ID}" \
    --policy-file="eu-policy.yaml"

echo "EU resource locations policy applied."
cat eu-policy.yaml

# -----------------------------------------------------------
# 2. Set resource locations policy (US regions for FedRAMP)
# -----------------------------------------------------------
echo ""
echo "=== Setting resource locations policy (US regions for FedRAMP) ==="
cat > us-policy.yaml <<'EOF'
constraint: constraints/gcp.resourceLocations
listPolicy:
  allowedValues:
    - us-central1
    - us-east1
    - us-east4
    - us-west1
    - us-west2
    - us-west3
EOF

gcloud resource-manager org-policies set-policy \
    --organization="${ORG_ID}" \
    --policy-file="us-policy.yaml"

echo "US resource locations policy applied."

# -----------------------------------------------------------
# 3. Set resource locations policy (Canada regions)
# -----------------------------------------------------------
echo ""
echo "=== Setting resource locations policy (Canada regions) ==="
cat > ca-policy.yaml <<'EOF'
constraint: constraints/gcp.resourceLocations
listPolicy:
  allowedValues:
    - northamerica-northeast1
    - northamerica-northeast2
EOF

gcloud resource-manager org-policies set-policy \
    --organization="${ORG_ID}" \
    --policy-file="ca-policy.yaml"

echo "Canada resource locations policy applied."

# -----------------------------------------------------------
# 4. Set domain restriction policy
# -----------------------------------------------------------
echo ""
echo "=== Setting domain restriction policy ==="
cat > domain-policy.yaml <<'EOF'
constraint: constraints/iam.allowedPolicyMemberDomains
listPolicy:
  allowedValues:
    - example.com
    - sub.example.com
EOF

gcloud resource-manager org-policies set-policy \
    --organization="${ORG_ID}" \
    --policy-file="domain-policy.yaml"

echo "Domain restriction policy applied."

# -----------------------------------------------------------
# 5. List all org policies
# -----------------------------------------------------------
echo ""
echo "=== Listing all org policies ==="
gcloud resource-manager org-policies list \
    --organization="${ORG_ID}" \
    --format="table(name,constraint,updateTime)"

# -----------------------------------------------------------
# 6. Create a custom constraint (e.g., disable GKE auto-upgrade)
# -----------------------------------------------------------
echo ""
echo "=== Creating custom constraint ==="
cat > custom-constraint.yaml <<'EOF'
name: organizations/${ORG_ID}/customConstraints/custom.disableGkeAutoUpgrade
resourceTypes:
- container.googleapis.com/NodePool
methodTypes:
- CREATE
- UPDATE
condition: "resource.management.autoUpgrade == false"
actionType: ALLOW
displayName: Disable GKE auto upgrade
description: Only allow GKE NodePool resource to be created or updated if AutoUpgrade is not enabled
EOF

gcloud org-policies set-custom-constraint \
    --organization="${ORG_ID}" \
    --path="custom-constraint.yaml"

echo "Custom constraint created."

# -----------------------------------------------------------
# 7. Create a resource lien (prevent project deletion)
# -----------------------------------------------------------
echo ""
echo "=== Creating resource lien ==="
gcloud alpha resource-manager liens create \
    --restrictions=resourcemanager.projects.delete \
    --reason="Super important production system - protected by security policy"

echo "Resource lien created."

# -----------------------------------------------------------
# 8. List resource liens
# -----------------------------------------------------------
echo ""
echo "=== Listing resource liens ==="
gcloud alpha resource-manager liens list \
    --project="${PROJECT_ID}" \
    --format="table(name,restrictions,reason)"

# -----------------------------------------------------------
# 9. Verify org policies are enforced
# -----------------------------------------------------------
echo ""
echo "=== Verifying org policies ==="
gcloud resource-manager org-policies describe \
    --organization="${ORG_ID}" \
    --constraint="constraints/gcp.resourceLocations" \
    --format="yaml(name,constraint,listPolicy)"

echo ""
echo "=== Done ==="
echo "Organization policies enforced for organization ${ORG_ID}"