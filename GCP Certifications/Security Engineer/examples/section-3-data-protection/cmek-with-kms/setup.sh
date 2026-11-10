#!/bin/bash
# ============================================================
# Section 3: Data Protection — Customer-Managed Encryption Keys (CMEK)
# ============================================================
# This script provides gcloud command equivalents for the
# CMEK with KMS Terraform example.
#
# CMEK gives you control over key lifecycle, rotation, and revocation
# while leveraging Cloud KMS managed infrastructure.
#
# Key hierarchy: Key Ring (regional) → Key (rotates) → Key Version
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
LOCATION="${2:-us-central1}"

echo "=== CMEK with KMS Setup ==="
echo "Project:  ${PROJECT_ID}"
echo "Location: ${LOCATION}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    cloudkms.googleapis.com \
    storage.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create Key Ring
# -----------------------------------------------------------
echo ""
echo "=== Creating Key Ring ==="
gcloud kms keyrings create "data-key-ring" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}"

# -----------------------------------------------------------
# 3. Create Crypto Key with automatic rotation
# -----------------------------------------------------------
echo ""
echo "=== Creating Crypto Key with daily rotation ==="
gcloud kms keys create "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --purpose=ENCRYPT_DECRYPT \
    --rotation-period=1d \
    --next-rotation-time="2024-01-01T00:00:00Z" \
    --description="CMEK for sensitive data encryption"

# -----------------------------------------------------------
# 4. Verify key configuration
# -----------------------------------------------------------
echo ""
echo "=== Verifying Crypto Key ==="
gcloud kms keys describe "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --format="yaml(name,purpose,rotationPeriod,nextRotationTime,primary.algorithm)"

# -----------------------------------------------------------
# 5. Create Cloud Storage bucket
# -----------------------------------------------------------
echo ""
echo "=== Creating Cloud Storage bucket ==="
gsutil mb -p "${PROJECT_ID}" -l "${LOCATION}" "gs://sensitive-data-bucket/"

# -----------------------------------------------------------
# 6. Apply CMEK to Cloud Storage bucket
# -----------------------------------------------------------
echo ""
echo "=== Applying CMEK to bucket ==="
gsutil kms encryption \
    -k "projects/${PROJECT_ID}/locations/${LOCATION}/keyRings/data-key-ring/cryptoKeys/data-encryption-key" \
    "gs://sensitive-data-bucket"

# -----------------------------------------------------------
# 7. Grant encryption/decryption permissions to service accounts
# -----------------------------------------------------------
echo ""
echo "=== Granting KMS permissions to service accounts ==="

# Compute service account
COMPUTE_SA="compute-sa@${PROJECT_ID}.iam.gserviceaccount.com"
gcloud kms keys add-iam-policy-binding "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --member="serviceAccount:${COMPUTE_SA}" \
    --role="roles/cloudkms.cryptoKeyEncrypterDecrypter"

# API service account
API_SA="api-sa@${PROJECT_ID}.iam.gserviceaccount.com"
gcloud kms keys add-iam-policy-binding "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --member="serviceAccount:${API_SA}" \
    --role="roles/cloudkms.cryptoKeyEncrypterDecrypter"

# Audit service account
AUDIT_SA="audit-sa@${PROJECT_ID}.iam.gserviceaccount.com"
gcloud kms keys add-iam-policy-binding "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --member="serviceAccount:${AUDIT_SA}" \
    --role="roles/cloudkms.cryptoKeyViewer"

# -----------------------------------------------------------
# 8. Demonstrate manual key rotation
# -----------------------------------------------------------
echo ""
echo "=== Manual key rotation ==="
# Create a new key version (triggers rotation)
gcloud kms keys versions create "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring"

# List key versions
echo ""
echo "=== Key Versions ==="
gcloud kms keys versions list "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --format="table(name,state,algorithm,createTime)"

# -----------------------------------------------------------
# 9. Create legacy key ring (for lifecycle management demo)
# -----------------------------------------------------------
echo ""
echo "=== Creating legacy key ring (us-east1) ==="
gcloud kms keyrings create "legacy-key-ring" \
    --project="${PROJECT_ID}" \
    --location="us-east1"

gcloud kms keys create "legacy-key" \
    --project="${PROJECT_ID}" \
    --location="us-east1" \
    --keyring="legacy-key-ring" \
    --purpose=ENCRYPT_DECRYPT \
    --description="Legacy key without auto-rotation"

# -----------------------------------------------------------
# 10. Verify IAM bindings
# -----------------------------------------------------------
echo ""
echo "=== Verifying KMS IAM bindings ==="
gcloud kms keys get-iam-policy "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" \
    --format="yaml(bindings)"

# -----------------------------------------------------------
# 11. Verify CMEK on bucket
# -----------------------------------------------------------
echo ""
echo "=== Verifying CMEK on bucket ==="
gsutil kms encryption gs://sensitive-data-bucket

echo ""
echo "=== Done ==="
echo "CMEK configured for project ${PROJECT_ID}"
echo "Key Ring: data-key-ring (${LOCATION})"
echo "Key: data-encryption-key (daily rotation)"
echo "Bucket: gs://sensitive-data-bucket (encrypted with CMEK)"
echo "Service accounts granted encrypter/decrypter and viewer roles"
