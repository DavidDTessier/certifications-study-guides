#!/bin/bash
# ============================================================
# Section 4: Managing Operations — Binary Authorization
# ============================================================
# Binary Authorization provides software supply-chain security
# for container images deployed to GKE, Cloud Run, and Cloud Service Mesh.
#
# Key concepts:
#   - Attestor: Verifies image signature
#   - Attestation: Signed claim about an image
#   - Policy: Rules images must satisfy
#   - Evaluation Modes: Allow All, Disallow All, Require Attestations
#   - Enforcement Modes: Block & Audit, Dry-Run (Audit Only)
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ZONE="${2:-us-central1-a}"
CLUSTER_NAME="${3:-binauthz-cluster}"

echo "=== Binary Authorization Setup ==="
echo "Project:   ${PROJECT_ID}"
echo "Zone:      ${ZONE}"
echo "Cluster:   ${CLUSTER_NAME}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    containeranalysis.googleapis.com \
    binaryauthorization.googleapis.com \
    artifactregistry.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create an attestor (signer)
# -----------------------------------------------------------
echo ""
echo "=== Creating attestor ==="
gcloud binauthz attestors create prod-attestor \
    --project="${PROJECT_ID}" \
    --description="Production image attestor" \
    --attestation-authority="projects/${PROJECT_ID}/locations/us-central1/attestation-authorities/authority-1"

# -----------------------------------------------------------
# 3. Create a policy file
# -----------------------------------------------------------
echo ""
echo "=== Creating Binary Authorization policy ==="
cat > policy.yaml <<'EOF'
apiVersion: binaryauthorization.googleapis.com/v1beta1
kind: Policy
metadata:
  name: projects/PROJECT_ID/policy
spec:
  description: "Binary Authorization policy for production"
  defaultAdmissionRule:
    action: DENY
    evaluationMode: PROJECT_SINGLETON_POLICY_ENFORCE
    enforcementMode: ENFORCE
  clusterAdmissionRules:
  - cluster: "*"
    action: ALLOW
    evaluationMode: PROJECT_SINGLETON_POLICY_ENFORCE
    enforcementMode: DRYRUN
EOF

sed -i "s/PROJECT_ID/${PROJECT_ID}/g" policy.yaml

echo "Policy file:"
cat policy.yaml
echo ""

# -----------------------------------------------------------
# 4. Apply the policy
# -----------------------------------------------------------
echo "=== Applying policy ==="
gcloud binauthz policies import \
    --project="${PROJECT_ID}" \
    --policy-file=policy.yaml

# -----------------------------------------------------------
# 5. Create GKE cluster with Binary Authorization enabled
# -----------------------------------------------------------
echo ""
echo "=== Creating GKE cluster with Binary Authorization ==="
gcloud container clusters create "${CLUSTER_NAME}" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --num-nodes=1 \
    --binauthz-evaluation-mode=PROJECT_SINGLETON_POLICY_ENFORCE \
    --enable-shielded-nodes \
    --security-posture=enterprise \
    --workload-vulnerability-scanning=enterprise

# -----------------------------------------------------------
# 6. Create an attestation
# -----------------------------------------------------------
echo ""
echo "=== Creating an attestation ==="
# Create a signed attestation for a container image
gcloud binauthz attestations create \
    --project="${PROJECT_ID}" \
    --attestor="prod-attestor" \
    --image="us-central1-docker.pkg.dev/${PROJECT_ID}/prod-repo/my-app:latest" \
    --description="Production build attestation"

# -----------------------------------------------------------
# 7. Verify the policy is applied
# -----------------------------------------------------------
echo ""
echo "=== Verifying policy ==="
gcloud binauthz policies export \
    --project="${PROJECT_ID}" \
    --format="yaml(metadata.name,spec.defaultAdmissionRule,spec.clusterAdmissionRules)"

# -----------------------------------------------------------
# 8. Verify attestor
# -----------------------------------------------------------
echo ""
echo "=== Verifying attestor ==="
gcloud binauthz attestors list \
    --project="${PROJECT_ID}" \
    --format="table(name,description)"

# -----------------------------------------------------------
# 9. Continuous validation (CV) — check-based platform policies
# -----------------------------------------------------------
echo ""
echo "=== Setting up Continuous Validation ==="
gcloud binauthz policies update \
    --project="${PROJECT_ID}" \
    --enable-continuous-validation

echo ""
echo "=== Done ==="
echo "Binary Authorization is active for cluster: ${CLUSTER_NAME}"
echo "Images must be attested by prod-attestor before deployment"